  
import 'package:music_near_me/app/domain/entities/place_entity.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/presentation/shared/widget/mode_switch_button.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeTopBar extends StatelessWidget {
  final VoidCallback? onNotificationTap;
  final VoidCallback? onLocationTap;
  final VoidCallback? onSwitchRole;
  final PlaceEntity? driverLocation;
  final bool hasUnreadNotifications;

  const HomeTopBar({
    required this.hasUnreadNotifications,
    this.onNotificationTap,
    this.onLocationTap,
    this.onSwitchRole,
    this.driverLocation,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: _buildLocationInfo(context),
          ),
          SizedBox(width: 8.w),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (onSwitchRole != null) ...[
                _buildSwitchButton(context),
                SizedBox(width: 8.w),
              ],
              InkWell(
                onTap: onNotificationTap,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.17),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: SvgPicture.asset(
                    hasUnreadNotifications
                        ? AppAssets.icNotificationOn
                        : AppAssets.icNotificationOff,
                    width: 20,
                    height: 20,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLocationInfo(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Location',
          style: context.textTheme.bodySmall?.copyWith(color: Colors.white),
        ),
        SizedBox(height: 4.h),
        GestureDetector(
          onTap: onLocationTap,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.location_on, color: Colors.white, size: 20),
              SizedBox(width: 6.w),
              Flexible(
                child: Text(
                  driverLocation?.displayName ?? 'Select Location',
                  style: context.textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
              SizedBox(width: 4.w),
              const Icon(Icons.keyboard_arrow_down, color: Colors.white, size: 18),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSwitchButton(BuildContext context) {
    return ModeSwitchButton(
      currentMode: UserMode.driver,
      onTap: onSwitchRole,
    );
  }
}
