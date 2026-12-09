import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';

/// الطرف التاني بالمحادثة (بائع، مشتري، مكتب...).
class ChatUser extends Equatable {
  const ChatUser({
    required this.id,
    required this.name,
    this.avatarUrl,
    this.phone,
    this.verified = false,
    this.online = false,
    this.lastSeenAt,
    this.rating,
    this.completedDeals = 0,
  });

  /// محادثة «دعم إتمام» المباشرة (ST11-1).
  static const String supportId = 'etmam-support';

  final String id;
  final String name;
  final String? avatarUrl;

  bool get isSupport => id == supportId;

  /// لزر الاتصال بالتوب بار (null = ما بيظهر رقمه).
  final String? phone;
  final bool verified;
  final bool online;

  /// «آخر ظهور اليوم 3:12 م».
  final DateTime? lastSeenAt;

  /// للشيب «معلن موثّق · 4.8 ★ · 7 صفقات» ببداية أول محادثة (CH02).
  final double? rating;
  final int completedDeals;

  @override
  List<Object?> get props => [id, name, avatarUrl, phone, verified, online, lastSeenAt, rating, completedDeals];
}

/// الإعلان اللي المحادثة عنه (الشيب الصغير بالقائمة، والكرت بأول رسالة CHD01).
class ChatListingRef extends Equatable {
  const ChatListingRef({
    required this.id,
    required this.kind,
    required this.title,
    required this.number,
    required this.country,
    this.price,
    this.imageUrl,
    this.categoryLabel = '',
    this.location = '',
  });

  final String id;
  final ListingKind kind;
  final String title;
  final int number;
  final Country country;
  final num? price;
  final String? imageUrl;

  /// «مطاعم».
  final String categoryLabel;

  /// «السعودية · الرياض · حي النرجس».
  final String location;

  @override
  List<Object?> get props => [id, kind, title, number, country, price, imageUrl, categoryLabel, location];
}

enum MessageKind {
  text,

  /// إعلان انبعت بالمحادثة (كرت صغير «عرض الإعلان ←»).
  listing,

  /// أول رسالة بمحادثة جديدة عن إعلان (كرت كبير بالصورة والسعر، CHD01).
  listingCard,
  voice,
  image,
}

enum MessageStatus { sending, sent, read, failed }

class ChatMessage extends Equatable {
  const ChatMessage({
    required this.id,
    required this.kind,
    required this.isMine,
    required this.sentAt,
    this.text = '',
    this.listing,
    this.voiceSeconds,
    this.imageUrl,
    this.status = MessageStatus.sent,
    this.autoWelcome = false,
  });

  final String id;
  final MessageKind kind;
  final bool isMine;
  final DateTime sentAt;
  final String text;
  final ChatListingRef? listing;
  final int? voiceSeconds;
  final String? imageUrl;
  final MessageStatus status;

  /// «رسالة ترحيب تلقائية» من البائع.
  final bool autoWelcome;

  ChatMessage copyWith({MessageStatus? status, String? id}) => ChatMessage(
    id: id ?? this.id,
    kind: kind,
    isMine: isMine,
    sentAt: sentAt,
    text: text,
    listing: listing,
    voiceSeconds: voiceSeconds,
    imageUrl: imageUrl,
    status: status ?? this.status,
    autoWelcome: autoWelcome,
  );

  @override
  List<Object?> get props => [id, kind, isMine, sentAt, text, listing, voiceSeconds, imageUrl, status, autoWelcome];
}

/// محادثة بالقائمة (CH01) أو مفتوحة (CH03).
class Conversation extends Equatable {
  const Conversation({
    required this.id,
    required this.user,
    this.listing,
    this.lastMessage,
    this.unread = 0,
    this.pinned = false,
    this.archived = false,
    this.mutedUntil,
    this.mutedForever = false,
    this.typing = false,
  });

  final String id;
  final ChatUser user;
  final ChatListingRef? listing;
  final ChatMessage? lastMessage;
  final int unread;
  final bool pinned;
  final bool archived;
  final DateTime? mutedUntil;
  final bool mutedForever;

  /// «يكتب الآن».
  final bool typing;

  bool isMuted(DateTime now) => mutedForever || (mutedUntil?.isAfter(now) ?? false);

  Conversation copyWith({
    ChatMessage? lastMessage,
    int? unread,
    bool? pinned,
    bool? archived,
    DateTime? Function()? mutedUntil,
    bool? mutedForever,
    bool? typing,
  }) {
    return Conversation(
      id: id,
      user: user,
      listing: listing,
      lastMessage: lastMessage ?? this.lastMessage,
      unread: unread ?? this.unread,
      pinned: pinned ?? this.pinned,
      archived: archived ?? this.archived,
      mutedUntil: mutedUntil == null ? this.mutedUntil : mutedUntil(),
      mutedForever: mutedForever ?? this.mutedForever,
      typing: typing ?? this.typing,
    );
  }

  @override
  List<Object?> get props => [
    id,
    user,
    listing,
    lastMessage,
    unread,
    pinned,
    archived,
    mutedUntil,
    mutedForever,
    typing,
  ];
}

/// تابات قائمة المحادثات (CH01).
enum ChatsFilter { all, unread, archived }

/// مدة كتم الإشعارات (CH07).
enum MuteDuration {
  hour('1h'),
  eightHours('8h'),
  week('1w'),
  always('always');

  MuteDuration(this.apiValue);

  final String apiValue;

  /// null = دائماً.
  Duration? get duration => switch (this) {
    MuteDuration.hour => const Duration(hours: 1),
    MuteDuration.eightHours => const Duration(hours: 8),
    MuteDuration.week => const Duration(days: 7),
    MuteDuration.always => null,
  };
}

/// CH06 · الصور والروابط المرسلة.
class ChatMedia extends Equatable {
  const ChatMedia({this.photos = const [], this.links = const []});

  final List<ChatPhoto> photos;
  final List<ChatLink> links;

  @override
  List<Object?> get props => [photos, links];
}

class ChatPhoto extends Equatable {
  const ChatPhoto({required this.url, required this.sentAt, this.isVideo = false});

  final String url;
  final DateTime sentAt;
  final bool isVideo;

  @override
  List<Object?> get props => [url, sentAt, isVideo];
}

class ChatLink extends Equatable {
  const ChatLink({required this.url, required this.title, required this.sentAt});

  final String url;
  final String title;
  final DateTime sentAt;

  @override
  List<Object?> get props => [url, title, sentAt];
}

/// قائمة المحادثات مع «متصلين الآن» وعدد غير المقروءة.
class ChatsOverview extends Equatable {
  const ChatsOverview({required this.conversations, this.online = const [], this.unreadTotal = 0});

  final List<Conversation> conversations;
  final List<ChatUser> online;
  final int unreadTotal;

  @override
  List<Object?> get props => [conversations, online, unreadTotal];
}
