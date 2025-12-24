  
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FacilityItem extends StatelessWidget {
  final String title;
  final String iconPath;
  final bool isSelected;
  final VoidCallback onTap;

  const FacilityItem({
    super.key,
    required this.title,
    required this.iconPath,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: dimen_10.w,
          vertical: dimen_10.h,
        ),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? context.color.primary : context.color.primary.withValues(alpha: 0.3),
            width: isSelected ? 2.0 : 1.0,
          ),
          borderRadius: BorderRadius.circular(dimen_12.r),
          color: Colors.transparent,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start, // Left align content
          children: [
            // Icon - aligned to start
            Align(
              alignment: Alignment.centerLeft,
              child: SvgPicture.asset(
                iconPath,
                width: dimen_32.w,
                height: dimen_32.h,
                colorFilter: ColorFilter.mode(
                  context.color.primary,
                  BlendMode.srcIn,
                ),
              ),
            ),
            SizedBox(height: dimen_12.h),
            // Title - left aligned
            Text(
              title,
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.color.primary,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
              textAlign: TextAlign.left, // Left align text
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
