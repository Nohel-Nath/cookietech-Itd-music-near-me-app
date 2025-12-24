
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:music_near_me/app/presentation/styles/text_styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'loader.dart';

class SocialLoginButton extends StatelessWidget {
  final String text;
  final String iconAsset;
  final VoidCallback? onTap;
  final Color? borderColor;
  final Color? textColor;
  final double height;
  final double iconSize;
  final double borderRadius;
  final bool loading;

  const SocialLoginButton({
    super.key,
    required this.text,
    required this.iconAsset,
    this.onTap,
    this.borderColor,
    this.textColor,
    this.height = 56,
    this.iconSize = 28,
    this.borderRadius = 32,
    this.loading = false,
  });

  //minimumSize` - Size(64, 36)

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: dimen_8.h),
      child: InkWell(
        borderRadius: BorderRadius.circular(borderRadius.r),
        onTap: loading ? null : onTap,
        child: Container(
          height: height.h,
          decoration: BoxDecoration(
            border: Border.all(color: borderColor ?? Colors.black54, width: 1),
            borderRadius: BorderRadius.circular(borderRadius.r),
            color: Colors.transparent,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(width: dimen_24.w),
              SvgPicture.asset(
                iconAsset,
                width: iconSize.w,
                height: iconSize.h,
              ),
              SizedBox(width: dimen_24.w),
              Expanded(
                child: Text(
                  text,
                  style: titleMedium.copyWith(
                    color: textColor ?? Colors.black87,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              loading ? const Loader(size: dimen_30) : const SizedBox(),
              SizedBox(width: dimen_24.w),
            ],
          ),
        ),
      ),
    );
  }
} 