  
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/presentation/modules/host_home/widgets/host_home_top_bar.dart';
import 'package:music_near_me/app/presentation/modules/notification/view_model/unread_notification_view_model.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class HostSliverAppbar extends StatefulWidget {
  final VoidCallback? onNotificationTap;
  final VoidCallback? onSwitchRole;
  final Profile? profile;
  final UnreadNotificationViewModel unreadNotificationViewModel;
  final int bookingCount;

  const HostSliverAppbar({
    required this.unreadNotificationViewModel,
    this.onNotificationTap,
    this.onSwitchRole,
    this.profile,
    required this.bookingCount,
    super.key,
  });

  @override
  State<HostSliverAppbar> createState() => _HostSliverAppbarState();
}

class _HostSliverAppbarState extends State<HostSliverAppbar> {
  final GlobalKey _contentKey = GlobalKey();
  double _expandedHeight = 200.0; // Default fallback height

  @override
  void initState() {
    super.initState();
    // Schedule a post-frame callback to measure content
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _measureContentHeight();
    });
  }

  void _measureContentHeight() {
    if (_contentKey.currentContext != null) {
      final RenderBox? renderBox = 
          _contentKey.currentContext!.findRenderObject() as RenderBox?;
      if (renderBox != null) {
        final double contentHeight = renderBox.size.height;
        final double toolbarHeight = 70.h;
        final double totalHeight = toolbarHeight + contentHeight;
        
        if (mounted && _expandedHeight != totalHeight) {
          setState(() {
            _expandedHeight = totalHeight;
          });
        }
      }
    }
  }

  @override
  void didUpdateWidget(HostSliverAppbar oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Re-measure when widget updates (e.g., when booking count changes)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _measureContentHeight();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      backgroundColor: context.color.tertiary,
      pinned: true,
      elevation: 0,
      expandedHeight: _expandedHeight,
      toolbarHeight: 70.h,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24.r)),
      ),
      title: StateBuilder(
        state: widget.unreadNotificationViewModel.hasUnreadNotificationsState,
        builder: (context, value, _) {
          return HostHomeTopBar(
            onNotificationTap: widget.onNotificationTap,
            onSwitchRole: widget.onSwitchRole,
            profile: widget.profile,
            hasUnreadNotifications: value,
          );
        },
      ),
      centerTitle: false,
      titleSpacing: 0,
      automaticallyImplyLeading: false,
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          children: [
            Align(
              alignment: Alignment.bottomRight,
              child: SvgPicture.asset(AppAssets.homeAppbarBg),
            ),
            // Booking count message
            Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                key: _contentKey,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Text(
                    //   'Searches in Dhaka are up 15% this Night (likely due to Concert)',
                    //   style: TextStyle(
                    //     color: Colors.white.withValues(alpha: 0.9),
                    //     fontSize: 16.sp,
                    //     fontStyle: FontStyle.italic,
                    //     fontWeight: FontWeight.w800,
                    //   ),
                    // ),
                    // SizedBox(height: 4.h),
                    Text(
                      _getCurrentDateTime(),
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.7),
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      _getBookingMessage(),
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getCurrentDateTime() {
    final now = DateTime.now();

    // Format day with ordinal suffix
    final day = now.day;
    String daySuffix;
    if (day >= 11 && day <= 13) {
      daySuffix = 'th';
    } else {
      switch (day % 10) {
        case 1:
          daySuffix = 'st';
          break;
        case 2:
          daySuffix = 'nd';
          break;
        case 3:
          daySuffix = 'rd';
          break;
        default:
          daySuffix = 'th';
      }
    }

    // Month abbreviations
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    final month = months[now.month - 1];
    final year = now.year;
    final hour = now.hour.toString().padLeft(2, '0');
    final minute = now.minute.toString().padLeft(2, '0');

    return '$day$daySuffix $month $year • $hour:$minute';
  }

  String _getBookingMessage() {
    if (widget.profile == null) return 'You have no bookings today';
    if (widget.bookingCount == 0) {
      return 'You have no bookings today';
    } else if (widget.bookingCount == 1) {
      return 'Congratulations You have 1 booking today';
    } else {
      return 'Congratulations You have ${widget.bookingCount} bookings today';
    }
  }
}
