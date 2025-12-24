
import 'package:music_near_me/app/presentation/shared/widget/search_text_field.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      padding: EdgeInsets.symmetric(horizontal: dimen_16.w).copyWith(
        bottom: dimen_24.h,
      ),
      child: Row(
        children: [
          const Expanded(
            child: SearchTextField(
              hintText: 'Search Parking',
            ),
          ),
          SizedBox(width: 12.w),
          Container(
            width: 50.h,
            height: 50.h,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.tune, color: context.color.primary, size: 28),
          ),
        ],
      ),
    );
  }
}
