
import 'package:music_near_me/app/domain/model/notification.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationItem extends StatelessWidget {
  final AppNotification notification;
  final VoidCallback? onTap;

  const NotificationItem({
    super.key,
    required this.notification,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: dimen_24.w, vertical: dimen_8.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon
            Container(
              width: dimen_48.w,
              height: dimen_48.h,
              decoration: BoxDecoration(
                color: _getNotificationIconColor(notification.type).withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                _getNotificationIcon(notification.type),
                color: _getNotificationIconColor(notification.type),
                size: dimen_24.sp,
              ),
            ),
            SizedBox(width: dimen_16.w),
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          notification.title,
                          style: context.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      Text(
                        _formatTimeAgo(notification.createdAt),
                        style: context.textTheme.bodySmall?.copyWith(
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                  if (notification.description.isNotEmpty) ...[
                    SizedBox(height: dimen_4.h),
                    Text(
                      notification.description,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: Colors.grey.shade600,
                        height: 1.4,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  SizedBox(height: dimen_16.h),
                ],
              ),
            ),
            // Unread indicator
            if (!notification.isRead)
              Container(
                width: dimen_8.w,
                height: dimen_8.h,
                margin: EdgeInsets.only(left: dimen_8.w, top: dimen_4.h),
                decoration: BoxDecoration(
                  color: context.color.primary,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }

  IconData _getNotificationIcon(NotificationType type) {
    switch (type) {
      case NotificationType.booking:
        return Icons.event_available;
      case NotificationType.payment:
        return Icons.account_balance_wallet;
      case NotificationType.review:
        return Icons.star_outline;
      case NotificationType.reminder:
        return Icons.access_time;
      case NotificationType.cancellation:
        return Icons.event_busy;
      case NotificationType.system:
        return Icons.notifications;
    }
  }

  Color _getNotificationIconColor(NotificationType type) {
    switch (type) {
      case NotificationType.booking:
        return Colors.green;
      case NotificationType.payment:
        return Colors.blue;
      case NotificationType.review:
        return Colors.amber;
      case NotificationType.reminder:
        return Colors.orange;
      case NotificationType.cancellation:
        return Colors.red;
      case NotificationType.system:
        return Colors.grey;
    }
  }

  String _formatTimeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h';
    } else {
      return '${difference.inDays}d';
    }
  }
}
