  
import 'package:music_near_me/app/presentation/styles/colors.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddParkingStepHeader extends StatelessWidget {
  final String title;
  final String description;

  const AddParkingStepHeader({super.key, required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title,
          style: context.textTheme.displayMedium?.copyWith(fontSize: dimen_30.sp),
        ),
        SizedBox(height: dimen_8.h),
        Text(
          description,
          style: context.textTheme.bodySmall?.copyWith(color: greyTextColor, fontWeight: FontWeight.w200),
        ),
      ],
    );
  }
}


