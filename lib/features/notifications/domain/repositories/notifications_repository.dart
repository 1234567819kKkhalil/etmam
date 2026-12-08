import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/features/notifications/domain/entities/app_notification.dart';

abstract interface class NotificationsRepository {
  /// NT01 / NT02 · الإشعارات حسب التاب، مع عدد غير المقروء بكل تاب.
  ResultFuture<NotificationsFeed> getNotifications({NotificationCategory category = NotificationCategory.all});

  ResultFuture<void> markRead(String id);

  /// «تحديد الكل كمقروء».
  ResultFuture<void> markAllRead();
}
