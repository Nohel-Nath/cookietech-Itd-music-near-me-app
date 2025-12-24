
import '../../domain/model/notification_model.dart';
import '../../routes/app_routes.dart';
import '../../utlis/log.dart';
import 'app_service.dart';



/// Service responsible for handling notification actions and navigation.
class NotificationHandler {
  /// Handles the tap action for a notification, performing navigation if appropriate.
  /// It also contains logic to suppress redundant navigations.
  Future<void> handleNotificationTap(NotificationModel notification) async {
    try {
      Log.info(
        'Handling notification tap for event: ${notification.event.name}',
      );

      await _navigateTo(notification);
      Log.info('Notification tap handled successfully.');
    } catch (e) {
      Log.error('Failed to handle notification tap: $e');
    }
  }

  /// Determines if navigation for a notification should be suppressed.
  bool shouldSuppressNavigation(NotificationModel notification) {
    try {
      final currentRoute = AppService.currentRouteName;
      if (currentRoute == null) return false;

      // Don't navigate if the user is already on the target screen.
      switch (notification.event) {
        case NotificationEvent.messageReceived:
          return currentRoute == AppRoutes.chatRoom.name;
        default:
          return false;
      }
    } catch (e) {
      Log.error('Error in shouldSuppressNavigation: $e');
      return false; // Default to not suppressing on error.
    }
  }

  /// Performs navigation based on the notification type.
  Future<void> _navigateTo(NotificationModel notification) async {
    Log.debug('Notification Tapped');
  }
}
