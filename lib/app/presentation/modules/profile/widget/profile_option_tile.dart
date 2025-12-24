import 'package:music_near_me/app/presentation/styles/colors.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';

class ProfileOptionTile extends StatelessWidget {
  final IconData? icon; // Backwards compatibility
  final String? leadingAsset; // Preferred: asset path from AppAssets
  final String title;
  final VoidCallback onTap;
  final String? trailingAsset; // Optional trailing chevron asset

  const ProfileOptionTile({
    super.key,
    this.icon,
    this.leadingAsset,
    required this.title,
    required this.onTap,
    this.trailingAsset,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: darkGrey.withValues(alpha: 0.1), width: 1),
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: dimen_16.h,
            horizontal: dimen_24.w,
          ),
          child: Row(
            children: [
              _buildLeading(context),
              SizedBox(width: dimen_20.w),
              Expanded(
                child: Text(
                  title,
                  style: context.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              _buildTrailing(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLeading(BuildContext context) {
    if (leadingAsset != null && leadingAsset!.isNotEmpty) {
      return SvgPicture.asset(
        leadingAsset!,
        width: 24.sp,
        height: 24.sp,
        colorFilter: ColorFilter.mode(context.color.primary, BlendMode.srcIn),
      );
    }
    if (icon != null) {
      return Icon(icon, color: context.color.primary, size: 24.sp);
    }
    return SizedBox(width: 24.sp, height: 24.sp);
  }

  Widget _buildTrailing(BuildContext context) {
    final String chevronAsset =
        trailingAsset ?? AppAssets.iconsRightChevronIcon;
    return SvgPicture.asset(
      chevronAsset,
      width: 18.sp,
      height: 18.sp,
      colorFilter: ColorFilter.mode(Colors.grey.shade400, BlendMode.srcIn),
    );
  }
}
