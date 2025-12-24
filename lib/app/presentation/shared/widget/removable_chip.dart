  
import 'package:music_near_me/app/presentation/styles/colors.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RemovableChip extends StatelessWidget {
  final String label;
  final VoidCallback onRemove;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? borderColor;

  const RemovableChip({
    super.key,
    required this.label,
    required this.onRemove,
    this.backgroundColor,
    this.textColor,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: dimen_12.w,
        right: dimen_4.w,
        top: dimen_6.h,
        bottom: dimen_6.h,
      ),
      decoration: BoxDecoration(
        color: backgroundColor ?? lightGrey,
        borderRadius: BorderRadius.circular(dimen_20.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: context.textTheme.bodySmall?.copyWith(
              color: textColor ?? greyTextColor,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(width: dimen_4.w),
          GestureDetector(
            onTap: onRemove,
            child: Container(
              padding: EdgeInsets.all(dimen_2.w),
              child: Icon(
                Icons.close,
                size: dimen_16.sp,
                color: textColor ?? context.color.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
