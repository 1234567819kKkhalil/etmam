import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/chat/domain/entities/chat.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';

/// تحويل ردّ السيرفر لـ entities الشات. أسماء الحقول متفق عليها مع الباك اند (snake_case).
abstract final class ChatModels {
  static ChatsOverview overview(Map<String, dynamic> json) => ChatsOverview(
    conversations: _list(json['data'] ?? json['conversations'], conversation),
    online: _list(json['online'], user),
    unreadTotal: json['unread_total'] as int? ?? 0,
  );

  static Conversation conversation(Map<String, dynamic> json) => Conversation(
    id: json['id'].toString(),
    user: user(_map(json['user'])),
    listing: json['listing'] is Map<String, dynamic> ? listing(json['listing'] as Map<String, dynamic>) : null,
    lastMessage: json['last_message'] is Map<String, dynamic>
        ? message(json['last_message'] as Map<String, dynamic>)
        : null,
    unread: json['unread'] as int? ?? 0,
    pinned: json['pinned'] as bool? ?? false,
    archived: json['archived'] as bool? ?? false,
    mutedUntil: _date(json['muted_until']),
    mutedForever: json['muted_forever'] as bool? ?? false,
    typing: json['typing'] as bool? ?? false,
  );

  static ChatUser user(Map<String, dynamic> json) => ChatUser(
    id: json['id'].toString(),
    name: json['name'] as String? ?? '',
    avatarUrl: json['avatar'] as String?,
    phone: json['phone'] as String?,
    verified: json['verified'] as bool? ?? false,
    online: json['online'] as bool? ?? false,
    lastSeenAt: _date(json['last_seen_at']),
    rating: (json['rating'] as num?)?.toDouble(),
    completedDeals: json['completed_deals'] as int? ?? 0,
  );

  static ChatListingRef listing(Map<String, dynamic> json) => ChatListingRef(
    id: json['id'].toString(),
    kind: ListingKind.fromApi(json['kind'] as String?),
    title: json['title'] as String? ?? '',
    number: json['number'] as int? ?? 0,
    country: Country.fromCode(json['country'] as String?),
    price: json['price'] as num?,
    imageUrl: json['image'] as String?,
    categoryLabel: json['category_label'] as String? ?? '',
    location: json['location'] as String? ?? '',
  );

  static ChatMessage message(Map<String, dynamic> json) => ChatMessage(
    id: json['id'].toString(),
    kind: MessageKind.values.firstWhere(
      (kind) => kind.name == _camel(json['type'] as String?),
      orElse: () => MessageKind.text,
    ),
    isMine: json['is_mine'] as bool? ?? false,
    sentAt: _date(json['sent_at']) ?? DateTime.now(),
    text: json['text'] as String? ?? '',
    listing: json['listing'] is Map<String, dynamic> ? listing(json['listing'] as Map<String, dynamic>) : null,
    voiceSeconds: json['voice_seconds'] as int?,
    imageUrl: json['image'] as String?,
    status: switch (json['status'] as String?) {
      'read' => MessageStatus.read,
      'failed' => MessageStatus.failed,
      _ => MessageStatus.sent,
    },
    autoWelcome: json['auto_welcome'] as bool? ?? false,
  );

  static ChatMedia media(Map<String, dynamic> json) => ChatMedia(
    photos: _list(
      json['photos'],
      (item) => ChatPhoto(
        url: item['url'] as String? ?? '',
        sentAt: _date(item['sent_at']) ?? DateTime.now(),
        isVideo: item['is_video'] as bool? ?? false,
      ),
    ),
    links: _list(
      json['links'],
      (item) => ChatLink(
        url: item['url'] as String? ?? '',
        title: item['title'] as String? ?? '',
        sentAt: _date(item['sent_at']) ?? DateTime.now(),
      ),
    ),
  );

  /// «listing_card» ← «listingCard».
  static String? _camel(String? value) =>
      value?.replaceAllMapped(RegExp('_([a-z])'), (match) => match.group(1)!.toUpperCase());

  static DateTime? _date(Object? value) => value is String ? DateTime.tryParse(value)?.toLocal() : null;

  static Map<String, dynamic> _map(Object? value) => value is Map<String, dynamic> ? value : const {};

  static List<T> _list<T>(Object? value, T Function(Map<String, dynamic>) parse) =>
      value is List ? value.whereType<Map<String, dynamic>>().map(parse).toList() : const [];
}
