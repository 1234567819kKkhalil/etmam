import 'package:dio/dio.dart';
import 'package:etmam/core/network/api_endpoints.dart';
import 'package:etmam/features/notifications/data/models/notification_models.dart';
import 'package:etmam/features/notifications/domain/entities/app_notification.dart';

abstract interface class NotificationsRemoteDataSource {
  Future<NotificationsFeed> getNotifications({NotificationCategory category = NotificationCategory.all});

  Future<void> markRead(String id);

  Future<void> markAllRead();
}

class NotificationsRemoteDataSourceImpl implements NotificationsRemoteDataSource {
  NotificationsRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<NotificationsFeed> getNotifications({NotificationCategory category = NotificationCategory.all}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.notifications,
      queryParameters: {if (category != NotificationCategory.all) 'category': category.apiValue},
    );
    return NotificationModels.feed(response.data ?? const {});
  }

  @override
  Future<void> markRead(String id) => _dio.post<void>(ApiEndpoints.notificationRead(id));

  @override
  Future<void> markAllRead() => _dio.post<void>(ApiEndpoints.notificationsReadAll);
}
