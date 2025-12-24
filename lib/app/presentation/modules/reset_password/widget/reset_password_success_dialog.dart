
import 'package:music_near_me/app/presentation/shared/widget/primary_button.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ResetPasswordSuccessDialog extends StatelessWidget {
  final VoidCallback? onLogin;

  const ResetPasswordSuccessDialog({this.onLogin, super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      child: Padding(
        padding:  EdgeInsets.symmetric(
          horizontal: dimen_24.w,
          vertical: dimen_24.h,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            // SizedBox(height: dimen_24.h),
            SvgPicture.asset(
              AppAssets.successTickIcon,
              width: dimen_100.sp,
              height: dimen_100.sp,
            ),
            SizedBox(height: dimen_20.h),
            Text(
              context.localized.passwordChangedTitle,
              style: context.textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: dimen_16.h),
            Text(
              context.localized.passwordChangedDesc,
              style: context.textTheme.labelMedium,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: dimen_40.h),
            PrimaryButton(
              child: Text(
                context.localized.loginNowButton,
                style: context.textTheme.labelLarge?.copyWith(
                  color: Colors.white,
                  fontSize: dimen_16.sp,
                ),
              ),
              onPressed: () {
                onLogin?.call();
              },
            ),
            // SizedBox(height: dimen_24.h),
          ],
        ),
      ),
    );
  }
}
