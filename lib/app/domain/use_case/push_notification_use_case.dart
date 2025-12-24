
import 'package:music_near_me/app/core/services/push_notification_service.dart';


/// Use case for managing push notifications
class PushNotificationUseCase {
  final PushNotificationService _pushNotificationService;

  PushNotificationUseCase() : _pushNotificationService = PushNotificationService();

  /// Get FCM token
  Future<String?> getToken() async {
    return _pushNotificationService.getToken();
  }




  /// Cancel all notifications
  Future<void> cancelAllNotifications() async {
    await _pushNotificationService.cancelAllNotifications();
  }

  /// Cancel specific notification
  Future<void> cancelNotification(int id) async {
    await _pushNotificationService.cancelNotification(id);
  }

  /// Delete FCM token
  Future<void> deleteToken() async {
    await _pushNotificationService.deleteToken();
  }
}
