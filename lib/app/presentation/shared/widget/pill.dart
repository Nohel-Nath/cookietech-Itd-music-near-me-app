
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Pill extends StatelessWidget {
  final Color? color;
  final Color? textColor;
  const Pill({
    super.key,
    required this.text,
    this.color,
    this.textColor
  });

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: color ?? context.color.surface,
        borderRadius: BorderRadius.circular(30.r),
        border: Border.all(color: context.color.secondary),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor ?? context.color.primary,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}