import 'package:music_near_me/app/utlis/context_ext.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SelectionRadioButton extends StatelessWidget {
  final bool isSelected;

  const SelectionRadioButton({super.key, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24.w,
      height: 24.h,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected ? context.color.primary : Colors.grey.shade300,
          width: 2,
        ),
      ),
      child: isSelected
          ? Container(
              margin: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: context.color.primary,
                shape: BoxShape.circle,
              ),
            )
          : null,
    );
  }
}
