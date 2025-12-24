
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/presentation/shared/widget/mode_switch_button.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HostHomeTopBar extends StatelessWidget {
  final VoidCallback? onNotificationTap;
  final VoidCallback? onSwitchRole;
  final Profile? profile;
  final bool hasUnreadNotifications;

  const HostHomeTopBar({
    required this.hasUnreadNotifications,
    this.onNotificationTap,
    this.onSwitchRole,
    this.profile,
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
          _buildHostInfo(context),
          const Spacer(),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (onSwitchRole != null) ...[
                _buildSwitchButton(context),
                SizedBox(width: 8.w),
              ],
              _buildNotificationButton(context),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHostInfo(BuildContext context) {
    return Text(
      'Welcome ${_getDisplayName()}',
      style: context.textTheme.headlineMedium?.copyWith(
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildNotificationButton(BuildContext context) {
    return InkWell(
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
    );
  }

  String _getDisplayName() {
    if (profile == null) return 'Guest';
    final full = profile!.name.trim();
    if (full.isEmpty) {
      // Extract first name from email if full name is empty
      final emailParts = profile!.email.split('@');
      return emailParts.isNotEmpty ? emailParts.first : 'Guest';
    }
    // Extract first name only
    final nameParts = full.split(' ');
    return nameParts.isNotEmpty ? nameParts.first : 'Guest';
  }

  Widget _buildSwitchButton(BuildContext context) {
    return ModeSwitchButton(
      currentMode: UserMode.host,
      onTap: onSwitchRole,
    );
  }
}
