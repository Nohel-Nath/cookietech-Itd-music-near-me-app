
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class SearchCurrentLocationButton extends StatelessWidget {
  final VoidCallback? onTap;

  const SearchCurrentLocationButton({
    super.key,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: dimen_12.h),
        child: Row(
          children: [
            SvgPicture.asset(
              AppAssets.icDirectUp,
              width: dimen_20.w,
              height: dimen_20.w,
              colorFilter:  ColorFilter.mode(
               context.color.primary,
                BlendMode.srcIn,
              ),
            ),
            SizedBox(width: dimen_12.w),
            Text(
              'Use my current location',
              style: context.textTheme.titleMedium?.copyWith(
                fontSize: dimen_16.sp
              ),
            ),
          ],
        ),
      ),
    );
  }
}
