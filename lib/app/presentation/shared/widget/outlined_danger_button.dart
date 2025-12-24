import 'package:flutter/material.dart';
  
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OutlinedDangerButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String text;
  final bool isLoading;
  final bool isFullWidth;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;
  final TextStyle? textStyle;

  const OutlinedDangerButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.isLoading = false,
    this.isFullWidth = true,
    this.width,
    this.height,
    this.padding,
    this.borderRadius,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: isFullWidth ? double.infinity : width,
      height: height ?? dimen_48.h,
      child: OutlinedButton(
        onPressed: isLoading ? null : onPressed,
        style: OutlinedButton.styleFrom(
          padding: padding ?? EdgeInsets.symmetric(horizontal: dimen_16.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? dimen_8.r),
            side: BorderSide(
              color: context.color.error,
              width: 1.5,
            ),
          ),
          side: BorderSide(
            color: context.color.error,
            width: 1.5,
          ),
        ),
        child: isLoading
            ? SizedBox(
                width: dimen_24.w,
                height: dimen_24.h,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(context.color.error),
                ),
              )
            : Text(
                text,
                style: textStyle ??
                    context.textTheme.labelLarge?.copyWith(
                      color: context.color.error,
                      fontWeight: FontWeight.w600,
                    ),
              ),
      ),
    );
  }
} 