
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/use_case/get_notifications_use_case.dart';

class UnreadNotificationViewModel extends ViewModel {
  late final GetNotificationsUseCase _getNotificationsUseCase =
      inject<GetNotificationsUseCase>();

  // Single mutable state for unread notifications
  late final MutableState<bool> _hasUnreadNotificationsState =
      createMutableState<bool>(initialValue: false);

  // Getter for the unread notifications state
  MutableState<bool> get hasUnreadNotificationsState =>
      _hasUnreadNotificationsState;

  bool get hasUnreadNotifications => _hasUnreadNotificationsState.value;

  @override
  void onInit() {
    super.onInit();
    // Initial check for unread notifications
    checkUnreadNotifications();
  }

  /// Check for unread notifications
  Future<void> checkUnreadNotifications() async {
    try {
      const getNotificationsParams = GetNotificationsParams(
        page: 1,
        size: 1, // Only need to check if any exist
        unreadOnly: true,
      );

      final notifications = await _getNotificationsUseCase.execute(
        getNotificationsParams,
      );

      // Set state based on whether there are any unread notifications
      _hasUnreadNotificationsState.value = notifications.isNotEmpty;
    } catch (e) {
      // On error, assume no unread notifications
      _hasUnreadNotificationsState.value = false;
    }
  }

  /// Manually set the unread state (useful for optimistic updates
}
