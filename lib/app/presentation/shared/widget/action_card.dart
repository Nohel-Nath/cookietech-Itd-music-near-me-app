
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';



import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ActionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final IconData? icon;
  final Color? iconColor;
  final Color? backgroundColor;

  const ActionCard({
    super.key,
    required this.title,
    required this.subtitle,
    this.onTap,
    this.icon = Icons.arrow_forward_ios,
    this.iconColor,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: dimen_12.w, vertical: dimen_14.h),
        decoration: BoxDecoration(
          color: backgroundColor ?? context.color.primary.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(dimen_12.r),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: context.textTheme.titleMedium?.copyWith(
                      fontSize: dimen_18.sp,
                      color: context.color.primary,
                    ),
                  ),
                  SizedBox(height: dimen_4.h),
                  Text(
                    subtitle,
                    style: context.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            SizedBox(width: dimen_10.w),
            Container(
              width: dimen_32.w,
              height: dimen_32.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(dimen_16.r),
                border: Border.all(
                  color: iconColor ?? context.color.primary,
                  width: dimen_2.sp,
                ),
              ),
              child: Icon(
                icon,
                color: iconColor ?? context.color.primary,
                size: dimen_16.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
