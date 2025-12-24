import 'package:music_near_me/app/data/datasource/remote/base_datasource_impl.dart';
import 'package:music_near_me/app/data/datasource/remote/end_points.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/notifications_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/notification_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/read_all_notifications_response.dart';




abstract class NotificationsRemoteDataSource {
  /// Get notifications with pagination
  ///
  /// Returns [NotificationResponse] containing notifications data
  /// Throws [NetworkException] if request fails
  Future<NotificationResponse> getNotifications(NotificationsRequest request);

  /// Mark all notifications as read
  ///
  /// Returns [ReadAllNotificationsResponse] containing success message
  /// Throws [NetworkException] if request fails
  Future<ReadAllNotificationsResponse> markAllNotificationsAsRead();
}

class NotificationsRemoteDataSourceImpl extends BaseDatasourceImpl implements NotificationsRemoteDataSource {
  @override
  Future<NotificationResponse> getNotifications(NotificationsRequest request) async {
    return await client.get<NotificationResponse>(
      ApiRoutes.notifications.getNotifications,
      queryParameters: request.toQueryParameters(),
      parser: (data) => NotificationResponse.fromJson(data),
    );
  }

  @override
  Future<ReadAllNotificationsResponse> markAllNotificationsAsRead() async {
    return await client.patch<ReadAllNotificationsResponse>(
      ApiRoutes.notifications.markAllAsRead,
      parser: (data) => ReadAllNotificationsResponse.fromJson(data),
    );
  }
}