
import 'package:music_near_me/app/domain/entities/place_entity.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/presentation/styles/colors.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LocationSearchItem extends StatelessWidget {
  final PlaceEntity place;
  final VoidCallback? onTap;

  const LocationSearchItem({
    super.key,
    required this.place,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: dimen_12.h, horizontal: dimen_8.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                SvgPicture.asset(
                  AppAssets.icDirectUp,
                  width: dimen_16.w,
                  height: dimen_16.w,
                  colorFilter: ColorFilter.mode(
                    context.color.primary,
                    BlendMode.srcIn,
                  ),
                ),
                SizedBox(width: dimen_12.w),
                Expanded(
                  child: Text(
                    place.name,
                    style: context.textTheme.titleSmall?.copyWith(
                      fontSize: dimen_16.sp,
                    ),
                  ),
                ),
              ],
            ),
            if (place.formattedAddress != null) ...[
              SizedBox(height: dimen_2.h),
              Text(
                place.formattedAddress!,
                style: context.textTheme.titleSmall?.copyWith(
                  fontSize: dimen_14.sp,
                  color: darkGrey,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
} 