import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:etmam/features/notifications/domain/entities/app_notification.dart';

/// تحويل ردّ السيرفر لـ entities الإشعارات (snake_case).
abstract final class NotificationModels {
  static NotificationsFeed feed(Map<String, dynamic> json) {
    final items = json['data'];
    final counts = json['unread_counts'];
    return NotificationsFeed(
      items: items is List ? items.whereType<Map<String, dynamic>>().map(notification).toList() : const [],
      unreadCounts: {
        if (counts is Map<String, dynamic>)
          for (final category in NotificationCategory.values)
            if (counts[category.apiValue] case final int count) category: count,
      },
    );
  }

  static AppNotification notification(Map<String, dynamic> json) {
    final actor = json['actor'];
    final target = json['target'];
    return AppNotification(
      id: json['id'].toString(),
      type: NotificationType.fromApi(json['type'] as String?),
      title: json['title'] as String? ?? '',
      body: json['body'] as String? ?? '',
      createdAt: DateTime.tryParse(json['created_at'] as String? ?? '')?.toLocal() ?? DateTime.now(),
      read: json['read'] as bool? ?? false,
      actorName: actor is Map<String, dynamic> ? actor['name'] as String? : null,
      actorAvatarUrl: actor is Map<String, dynamic> ? actor['avatar'] as String? : null,
      target: target is Map<String, dynamic>
          ? NotificationTarget(
              listingId: target['listing_id']?.toString(),
              listingKind: target['listing_kind'] == null
                  ? null
                  : ListingKind.fromApi(target['listing_kind'] as String?),
              listingTitle: target['listing_title'] as String?,
              userId: target['user_id']?.toString(),
            )
          : const NotificationTarget(),
    );
  }
}
