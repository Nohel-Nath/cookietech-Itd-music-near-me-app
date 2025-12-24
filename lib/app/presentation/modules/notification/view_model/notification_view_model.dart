  
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/notification.dart';
import 'package:music_near_me/app/domain/use_case/get_notifications_use_case.dart';
import 'package:music_near_me/app/domain/use_case/mark_all_notifications_read_use_case.dart';
import 'package:music_near_me/app/utlis/log.dart';

class NotificationViewModel extends ViewModel {
  late final GetNotificationsUseCase _getNotificationsUseCase =
      inject<GetNotificationsUseCase>();
  late final MarkAllNotificationsReadUseCase _markAllNotificationsReadUseCase =
      inject<MarkAllNotificationsReadUseCase>();

  // Pagination state for notifications
  late final PagingCommandState<AppNotification> notificationsPagingState =
      createPagingCommandState<AppNotification>(
        pageLoader: _loadNotificationsPage,
        config: const PagingConfig(
          pageSize: 20,
          initialPage: 1,
          loadMoreThreshold: 0.85, // More conservative - load when 85% scrolled
          debounceMilliseconds:
              800, // Longer debounce to prevent rapid triggers
        ),
      );

  // Filter functionality
  bool _showUnreadOnly = false;
  late final MutableState<List<AppNotification>> _filteredNotificationsState =
      createMutableState<List<AppNotification>>(
        initialValue: <AppNotification>[],
      );

  bool get showUnreadOnly => _showUnreadOnly;

  // Reactive filtered notifications state
  MutableState<List<AppNotification>> get filteredNotificationsState =>
      _filteredNotificationsState;

  List<AppNotification> get filteredNotifications =>
      _showUnreadOnly
          ? _filteredNotificationsState.value
          : notificationsPagingState.value;

  int get unreadCount =>
      notificationsPagingState.value
          .where((notification) => !notification.isRead)
          .length;

  @override
  void onInit() {
    super.onInit();
    _markAllAsRead();
  }

  /// Load a page of notifications
  Future<List<AppNotification>> _loadNotificationsPage(
    PagingParams params,
  ) async {
    final getNotificationsParams = GetNotificationsParams(
      page: params.page,
      size: params.size,
      unreadOnly: _showUnreadOnly,
    );
    return await _getNotificationsUseCase.execute(getNotificationsParams);
  }

  /// Filter notifications by unread status
  void filterNotifications(bool unreadOnly) {
    _showUnreadOnly = unreadOnly;

    if (_showUnreadOnly) {
      _filteredNotificationsState.value =
          notificationsPagingState.value
              .where((notification) => !notification.isRead)
              .toList();
    } else {
      _filteredNotificationsState.value = <AppNotification>[];
    }
  }

  /// Clear filter and show all notifications
  void clearFilter() {
    _showUnreadOnly = false;
    _filteredNotificationsState.value = <AppNotification>[];
  }

  /// Get all notifications (for backward compatibility)
  List<AppNotification> get allNotifications => filteredNotifications;

  /// Mark all notifications as read
  Future<void> _markAllAsRead() async {
    try {
      // delay 5 sec
      await Future<void>.delayed(const Duration(seconds: 5));
      await _markAllNotificationsReadUseCase.execute();
    } catch (error) {
      Log.error('Error marking notifications as read: $error');
    }
  }
}
