import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/features/notifications/data/datasources/notifications_remote_data_source.dart';
import 'package:etmam/features/notifications/domain/entities/app_notification.dart';
import 'package:etmam/features/notifications/domain/repositories/notifications_repository.dart';

class NotificationsRepositoryImpl implements NotificationsRepository {
  NotificationsRepositoryImpl(this._remote);

  final NotificationsRemoteDataSource _remote;

  @override
  ResultFuture<NotificationsFeed> getNotifications({NotificationCategory category = NotificationCategory.all}) =>
      safeCall(() => _remote.getNotifications(category: category));

  @override
  ResultFuture<void> markRead(String id) => safeCall(() => _remote.markRead(id));

  @override
  ResultFuture<void> markAllRead() => safeCall(_remote.markAllRead);
}
