
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/domain/entities/place_entity.dart';
import 'package:music_near_me/app/presentation/modules/driver_home/view_model/booking_time_view_model.dart';
import 'package:music_near_me/app/presentation/modules/driver_home/widget/ai_search_button.dart';
import 'package:music_near_me/app/presentation/modules/driver_home/widget/booking_time_selector.dart';
import 'package:music_near_me/app/presentation/modules/driver_home/widget/home_top_bar.dart';
import 'package:music_near_me/app/presentation/modules/notification/view_model/unread_notification_view_model.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class HomeSliverAppbar extends StatefulWidget {
  final VoidCallback? onNotificationTap;
  final VoidCallback? onLocationTap;
  final VoidCallback? onTimeSelectionTap;
  final VoidCallback? onSwitchRole;
  final PlaceEntity? driverLocation;
  final BookingTimeViewModel bookingTimeViewModel;
  final UnreadNotificationViewModel unreadNotificationViewModel;
  final VoidCallback? onSearch;

  const HomeSliverAppbar({
    super.key,
    this.onNotificationTap,
    this.onLocationTap,
    this.onTimeSelectionTap,
    this.onSwitchRole,
    this.driverLocation,
    required this.bookingTimeViewModel,
    required this.unreadNotificationViewModel,
    this.onSearch,
  });

  @override
  State<HomeSliverAppbar> createState() => _HomeSliverAppbarState();
}

class _HomeSliverAppbarState extends State<HomeSliverAppbar> {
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
  void didUpdateWidget(HomeSliverAppbar oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Re-measure when widget updates (e.g., when booking time changes)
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
      title: StateBuilder<bool>(
        state: widget.unreadNotificationViewModel.hasUnreadNotificationsState,
        builder: (context, hasUnreadNotifications, _) {
          return HomeTopBar(
            onNotificationTap: widget.onNotificationTap,
            onLocationTap: widget.onLocationTap,
            onSwitchRole: widget.onSwitchRole,
            driverLocation: widget.driverLocation,
            hasUnreadNotifications: hasUnreadNotifications,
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

            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  key: _contentKey,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Enhanced booking time selector
                    SizedBox(height: 8.h),
                    BookingTimeSelector(
                      bookingTimeViewModel: widget.bookingTimeViewModel,
                      onTimeSelectionTap: widget.onTimeSelectionTap,
                    ),
                    SizedBox(height: 16.h),
                    
                    // AI Enhanced search button
                    SizedBox(
                      width: double.infinity,
                      child: AISearchButton(
                        onPressed: widget.onSearch,
                      ),
                    ),
                    SizedBox(height: 8.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}