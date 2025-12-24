
import 'package:music_near_me/app/domain/model/notification.dart';


abstract class NotificationRepository {
  /// Get notifications with pagination
  ///
  /// Returns [List<AppNotification>] containing notifications
  /// Throws [NetworkException] if request fails
  Future<List<AppNotification>> getNotifications({
    required int page,
    required int size,
    bool? unreadOnly,
  });

  /// Mark all notifications as read
  ///
  /// Throws [NetworkException] if request fails
  Future<void> markAllNotificationsAsRead();
}
