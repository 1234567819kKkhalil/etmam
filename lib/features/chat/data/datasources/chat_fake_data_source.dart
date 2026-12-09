import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/chat/data/datasources/chat_remote_data_source.dart';
import 'package:etmam/features/chat/domain/entities/chat.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';

/// محادثات وهمية بنفس محتوى فيجما (CH01–CH16 و CHD01–CHD02) لحد ما يجهز الـ API.
/// كل التغييرات (رسائل، تثبيت، أرشفة، كتم، حذف، حظر) بتنحفظ هون طول ما التطبيق شغّال.
/// لتشغيل الـ API الحقيقي: flutter run --dart-define=FAKE_DATA=false
class ChatFakeDataSource implements ChatRemoteDataSource {
  ChatFakeDataSource({DateTime Function()? clock, this._latency = const Duration(milliseconds: 450)})
    : _clock = clock ?? DateTime.now;

  final DateTime Function() _clock;
  final Duration _latency;

  late final DateTime _today = DateTime(_clock().year, _clock().month, _clock().day);
  late final Map<String, Conversation> _conversations = {for (final c in _seedConversations()) c.id: c};
  late final Map<String, List<ChatMessage>> _messages = {'c-1': _abuFaisalMessages()};
  final Set<String> _blocked = {};
  int _counter = 0;

  DateTime _at(int hour, int minute, {int daysAgo = 0}) =>
      _today.subtract(Duration(days: daysAgo)).add(Duration(hours: hour, minutes: minute));

  Future<void> _wait() => Future<void>.delayed(_latency);

  // ---------------------------------------------------------------------------

  @override
  Future<ChatsOverview> getChats({ChatsFilter filter = ChatsFilter.all, String query = ''}) async {
    await _wait();
    final term = query.trim();
    final visible = _conversations.values.where((c) => !_blocked.contains(c.user.id));
    final matches =
        visible.where((c) {
            final inTab = switch (filter) {
              ChatsFilter.all => !c.archived,
              ChatsFilter.unread => !c.archived && c.unread > 0,
              ChatsFilter.archived => c.archived,
            };
            if (!inTab) return false;
            if (term.isEmpty) return true;
            final listing = c.listing;
            return c.user.name.contains(term) ||
                (listing != null &&
                    (listing.title.contains(term) || '${listing.number}'.contains(term.replaceAll('#', ''))));
          }).toList()
          // المثبّتة فوق، وبعدين الأحدث
          ..sort((a, b) {
            if (a.pinned != b.pinned) return a.pinned ? -1 : 1;
            final at = a.lastMessage?.sentAt ?? DateTime(0);
            final bt = b.lastMessage?.sentAt ?? DateTime(0);
            return bt.compareTo(at);
          });
    return ChatsOverview(
      conversations: matches,
      online: _online.where((user) => !_blocked.contains(user.id)).toList(),
      unreadTotal: visible.where((c) => !c.archived).fold(0, (sum, c) => sum + c.unread),
    );
  }

  @override
  Future<Conversation> openConversation(String userId, {ChatListingRef? listing}) async {
    await _wait();
    final existing = _conversations.values.where((c) => c.user.id == userId);
    // نفس البائع ونفس الإعلان (أو بدون إعلان)؟ بنرجع المحادثة الموجودة
    for (final conversation in existing) {
      if (listing == null || conversation.listing?.id == listing.id) return conversation;
    }
    final user = _users[userId] ?? ChatUser(id: userId, name: 'معلن إتمام', avatarUrl: DemoImages.avatarKhaled);
    final id = 'c-new-${++_counter}';
    final now = _clock();
    final messages = <ChatMessage>[
      if (listing != null)
        ChatMessage(
          id: '$id-m1',
          kind: MessageKind.listingCard,
          isMine: true,
          sentAt: now,
          listing: listing,
          text: 'مرحباً، مهتم بهالمشروع 👋',
          status: MessageStatus.read,
        ),
      ChatMessage(
        id: '$id-m2',
        kind: MessageKind.text,
        isMine: false,
        sentAt: now,
        autoWelcome: true,
        text: listing != null
            ? 'أهلاً وسهلاً فيك 👋 شكراً لاهتمامك بالإعلان، تفضّل اسأل عن أي تفصيلة.'
            : user.isSupport
            ? 'أهلاً خالد 👋 أنا سارة من فريق دعم إتمام. كيف بقدر أساعدك اليوم؟'
            : 'أهلاً وسهلاً فيك 👋 نوّرت! أنا ${user.name}، تفضّل اسأل عن أي مشروع وبرد عليك بأسرع وقت.',
      ),
    ];
    final conversation = Conversation(id: id, user: user, listing: listing, lastMessage: messages.last);
    _conversations[id] = conversation;
    _messages[id] = messages;
    return conversation;
  }

  @override
  Future<List<ChatMessage>> getMessages(String conversationId) async {
    await _wait();
    return List.unmodifiable(_messages[conversationId] ?? const <ChatMessage>[]);
  }

  @override
  Future<ChatMessage> sendText(String conversationId, String text) =>
      _append(conversationId, kind: MessageKind.text, text: text.trim());

  @override
  Future<ChatMessage> sendImage(String conversationId, String path) =>
      _append(conversationId, kind: MessageKind.image, imageUrl: path);

  Future<ChatMessage> _append(
    String conversationId, {
    required MessageKind kind,
    String text = '',
    String? imageUrl,
  }) async {
    await _wait();
    final message = ChatMessage(
      id: '$conversationId-s${++_counter}',
      kind: kind,
      isMine: true,
      sentAt: _clock(),
      text: text,
      imageUrl: imageUrl,
    );
    _messages.putIfAbsent(conversationId, () => []).add(message);
    _update(conversationId, (c) => c.copyWith(lastMessage: message, typing: false));
    return message;
  }

  @override
  Future<void> markRead(String conversationId) async {
    await Future<void>.delayed(_latency ~/ 3);
    _update(conversationId, (c) => c.copyWith(unread: 0));
  }

  @override
  Future<void> setPinned(String conversationId, {required bool pinned}) async {
    await _wait();
    _update(conversationId, (c) => c.copyWith(pinned: pinned));
  }

  @override
  Future<void> setArchived(String conversationId, {required bool archived}) async {
    await _wait();
    _update(conversationId, (c) => c.copyWith(archived: archived));
  }

  @override
  Future<void> mute(String conversationId, MuteDuration? duration) async {
    await _wait();
    final period = duration?.duration;
    _update(
      conversationId,
      (c) => c.copyWith(
        mutedForever: duration == MuteDuration.always,
        mutedUntil: () => period == null ? null : _clock().add(period),
      ),
    );
  }

  @override
  Future<void> delete(String conversationId) async {
    await _wait();
    _conversations.remove(conversationId);
    _messages.remove(conversationId);
  }

  @override
  Future<void> block(String userId) async {
    await _wait();
    _blocked.add(userId);
  }

  @override
  Future<ChatMedia> getMedia(String conversationId) async {
    await _wait();
    final now = _clock();
    final sent = (_messages[conversationId] ?? const <ChatMessage>[])
        .where((message) => message.kind == MessageKind.image && message.imageUrl != null)
        .map((message) => ChatPhoto(url: message.imageUrl!, sentAt: message.sentAt));
    return ChatMedia(
      photos: [
        ...sent,
        for (final (index, image) in [
          DemoImages.kitchen,
          DemoImages.grillRestaurant,
          DemoImages.restaurantChain,
          DemoImages.store,
          DemoImages.sweets,
          DemoImages.coffee,
          DemoImages.villa,
          DemoImages.office,
        ].indexed)
          ChatPhoto(
            url: image,
            sentAt: now.subtract(Duration(days: index)),
            isVideo: index == 0,
          ),
      ],
      links: [
        ChatLink(url: 'https://etmam.app/project/p-5732', title: 'مطعم مشويات جاهز للبيع · #5732', sentAt: now),
        ChatLink(
          url: 'https://maps.google.com/?q=24.82,46.64',
          title: 'موقع المطعم · حي النرجس',
          sentAt: now.subtract(const Duration(days: 2)),
        ),
      ],
    );
  }

  void _update(String conversationId, Conversation Function(Conversation) change) {
    final conversation = _conversations[conversationId];
    if (conversation != null) _conversations[conversationId] = change(conversation);
  }

  // ---------------------------------------------------------------------------
  // بيانات فيجما
  // ---------------------------------------------------------------------------

  static const ChatListingRef grillRestaurant = ChatListingRef(
    id: 'p-5732',
    kind: ListingKind.sale,
    title: 'مطعم مشويات جاهز للبيع',
    number: 5732,
    country: Country.saudi,
    price: 450000,
    imageUrl: DemoImages.grillRestaurant,
    categoryLabel: 'مطاعم',
    location: 'السعودية · الرياض · حي النرجس',
  );

  late final Map<String, ChatUser> _users = {
    // ST11-1
    ChatUser.supportId: const ChatUser(id: ChatUser.supportId, name: 'دعم إتمام', verified: true, online: true),
    'u-501': ChatUser(
      id: 'u-501',
      phone: '+966551234567',
      name: 'أبو فيصل',
      avatarUrl: DemoImages.avatarSaeed,
      verified: true,
      online: true,
      lastSeenAt: _at(15, 12),
      rating: 4.8,
      completedDeals: 7,
    ),
    'u-503': const ChatUser(
      id: 'u-503',
      phone: '+966552210984',
      name: 'سارة القحطاني',
      avatarUrl: DemoImages.financierSara,
      verified: true,
      online: true,
      rating: 4.9,
      completedDeals: 4,
    ),
    'u-507': ChatUser(
      id: 'u-507',
      phone: '+966540918273',
      name: 'فهد العتيبي',
      avatarUrl: DemoImages.avatarFahad,
      lastSeenAt: _at(12, 30),
      rating: 4.6,
      completedDeals: 3,
    ),
    'u-510': ChatUser(
      id: 'u-510',
      phone: '+966112345678',
      name: 'عقارات الملقا',
      avatarUrl: DemoImages.office,
      verified: true,
      lastSeenAt: _at(18, 0, daysAgo: 1),
      rating: 4.7,
      completedDeals: 12,
    ),
    'u-506': const ChatUser(
      id: 'u-506',
      phone: '+966563310452',
      name: 'سعود الحربي',
      avatarUrl: DemoImages.financierAbdulaziz,
      verified: true,
      rating: 4.7,
      completedDeals: 5,
    ),
  };

  late final List<ChatUser> _online = [
    _users['u-501']!,
    const ChatUser(id: 'u-520', name: 'سارة', avatarUrl: DemoImages.financierSara, online: true),
    const ChatUser(id: 'u-521', name: 'ماجد', avatarUrl: DemoImages.avatarKhaled, online: true),
    const ChatUser(id: 'u-522', name: 'عبدالله', avatarUrl: DemoImages.avatarAbdullah, online: true),
    const ChatUser(id: 'u-523', name: 'أم ريم', avatarUrl: DemoImages.salonWomen, online: true),
  ];

  List<Conversation> _seedConversations() => [
    Conversation(
      id: 'c-1',
      user: _users['u-501']!,
      listing: grillRestaurant,
      unread: 2,
      pinned: true,
      typing: true,
      lastMessage: ChatMessage(
        id: 'c-1-last',
        kind: MessageKind.text,
        isMine: false,
        sentAt: _at(14, 41),
        text: 'تمام، بنقدر نعاين المطعم بكرة الساعة 5',
      ),
    ),
    Conversation(
      id: 'c-2',
      user: _users['u-503']!,
      listing: const ChatListingRef(
        id: 'p-5761',
        kind: ListingKind.sale,
        title: 'صالون كوافير نساء',
        number: 5761,
        country: Country.saudi,
        imageUrl: DemoImages.salonWomen,
        categoryLabel: 'صالونات',
      ),
      unread: 1,
      typing: true,
      lastMessage: ChatMessage(
        id: 'c-2-last',
        kind: MessageKind.text,
        isMine: false,
        sentAt: _at(13, 15),
        text: 'الصالون لسا متاح؟',
      ),
    ),
    Conversation(
      id: 'c-3',
      user: _users['u-507']!,
      listing: const ChatListingRef(
        id: 'p-5745',
        kind: ListingKind.sale,
        title: 'مقهى قهوة مختصة',
        number: 5745,
        country: Country.saudi,
        imageUrl: DemoImages.coffee,
        categoryLabel: 'مقاهي',
      ),
      unread: 1,
      lastMessage: ChatMessage(
        id: 'c-3-last',
        kind: MessageKind.voice,
        isMine: false,
        sentAt: _at(12, 2),
        voiceSeconds: 42,
      ),
    ),
    Conversation(
      id: 'c-4',
      user: _users['u-510']!,
      listing: const ChatListingRef(
        id: 'r-7108',
        kind: ListingKind.rent,
        title: 'فيلا دوبلكس مع مسبح',
        number: 7108,
        country: Country.saudi,
        imageUrl: DemoImages.villa,
        categoryLabel: 'فلل',
      ),
      lastMessage: ChatMessage(
        id: 'c-4-last',
        kind: MessageKind.text,
        isMine: true,
        sentAt: _at(19, 40, daysAgo: 1),
        text: 'أرسلت لك صور العقد',
        status: MessageStatus.read,
      ),
    ),
  ];

  /// CH03 · محادثة أبو فيصل.
  List<ChatMessage> _abuFaisalMessages() {
    ChatMessage text(int i, {required bool mine, required int minute, required String body}) => ChatMessage(
      id: 'c-1-m$i',
      kind: MessageKind.text,
      isMine: mine,
      sentAt: _at(15, minute),
      text: body,
      status: MessageStatus.read,
    );
    return [
      text(1, mine: false, minute: 5, body: 'أهلاً وسهلاً فيك 👋 نوّرت! أنا أبو فيصل، تفضّل اسأل عن أي مشروع.'),
      text(2, mine: true, minute: 7, body: 'وعليكم السلام، شفت بروفايلك وحابب أسأل عن المطاعم اللي عندك.'),
      text(3, mine: false, minute: 8, body: 'عندي مطعم مشويات بالنرجس ومقهى بالسالمية، أي واحد بيهمك أكثر؟'),
      ChatMessage(id: 'c-1-m4', kind: MessageKind.listing, isMine: false, sentAt: _at(15, 8), listing: grillRestaurant),
      ChatMessage(
        id: 'c-1-m5',
        kind: MessageKind.voice,
        isMine: true,
        sentAt: _at(15, 10),
        voiceSeconds: 18,
        status: MessageStatus.read,
      ),
      text(6, mine: false, minute: 11, body: 'أكيد، بتقدر تعاين بكرة الساعة 5 العصر 👍'),
      text(7, mine: true, minute: 12, body: 'تمام، بشوفك بكرة إن شاء الله'),
    ];
  }
}
