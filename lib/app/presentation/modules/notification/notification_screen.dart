
import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/domain/model/notification.dart';
import 'package:music_near_me/app/presentation/modules/notification/view_model/notification_view_model.dart';
import 'package:music_near_me/app/presentation/modules/notification/widget/notification_item.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_app_bar.dart';
import 'package:music_near_me/app/presentation/shared/widget/paging_scroll_view.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends ScreenState<NotificationScreen> {
  late final viewModel = factoryViewModel(() => NotificationViewModel());

  @override
  void initState() {
    _initialize();
    super.initState();
  }

  void _initialize() async {
    // 300 ms
    await Future<void>.delayed(const Duration(milliseconds: 300));

    viewModel.notificationsPagingState.execute(
      onLoading: (isLoading) {
        if (isLoading) {
          showLoading(lottieAsset: AppAssets.jsonParkSightLoader);
        }
      },
      onError: onError,
      onSuccess: (notifications) {
        hideLoading();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(context),
      body: Column(
        children: [
          Expanded(
            child: PagingScrollView<AppNotification>(
              pagingState: viewModel.notificationsPagingState,
              onLoadNextPage: () => viewModel.notificationsPagingState.executeNext(),
              onRefresh: () async {
                viewModel.clearFilter();
                viewModel.notificationsPagingState.refresh(
                  onLoading: (isLoading) {
                    if (isLoading) {
                      showLoading(lottieAsset: AppAssets.jsonParkSightLoader);
                    }
                  },
                  onError: onError,
                  onSuccess: (notifications) {
                    hideLoading();
                  },
                );
              },
              scrollableBuilder: (context) {
                return StateBuilder(
                  state: viewModel.filteredNotificationsState,
                  builder: (context, states, _) {
                    final filteredNotifications = viewModel.filteredNotifications;
                    return ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.symmetric(vertical: dimen_8.h),
                      itemCount: filteredNotifications.length,
                      separatorBuilder: (context, index) => SizedBox(height: dimen_4.h),
                      itemBuilder: (context, index) {
                        final notification = filteredNotifications[index];
                        return NotificationItem(
                          notification: notification,
                          onTap: () {
                            // Handle notification tap if needed
                          },
                        );
                      },
                    );
                  },
                );
              },
              emptyWidget: _buildEmptyState(),
            ),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
      title: 'Notification',
      centerTitle: true,
      actions: [
        StateBuilder(
          state: viewModel.notificationsPagingState,
          builder: (context, notifications, _) {
            return Container(
              margin: EdgeInsets.only(right: dimen_16.w),
              padding: EdgeInsets.symmetric(horizontal: dimen_16.w, vertical: dimen_8.h),
              decoration: BoxDecoration(
                color: context.color.primary,
                borderRadius: BorderRadius.circular(dimen_20.r),
              ),
              child: Text(
                '${viewModel.unreadCount} NEW',
                style: context.textTheme.labelSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          },
        ),
      ],
    );
  }


  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.notifications_none, size: dimen_64.sp, color: Colors.grey.shade400),
          SizedBox(height: dimen_16.h),
          Text(
            'No notifications found',
            style: context.textTheme.titleLarge?.copyWith(
              color: Colors.grey.shade600,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: dimen_8.h),
          Text(
            viewModel.showUnreadOnly
                ? 'No unread notifications'
                : 'We\'ll notify you when something important happens',
            style: context.textTheme.bodyMedium?.copyWith(color: Colors.grey.shade500),
            textAlign: TextAlign.center,
          ),
          if (viewModel.showUnreadOnly) ...[
            SizedBox(height: dimen_16.h),
            TextButton(
              onPressed: () {
                viewModel.clearFilter();
              },
              child: const Text('Show All Notifications'),
            ),
          ],
        ],
      ),
    );
  }
}