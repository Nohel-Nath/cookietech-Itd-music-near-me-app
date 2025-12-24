
import 'package:music_near_me/app/presentation/shared/widget/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ContinueButtonSection extends StatelessWidget {
  final VoidCallback? onPressed;
  final bool isEnabled;

  const ContinueButtonSection({
    super.key,
    required this.onPressed,
    required this.isEnabled,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        child: PrimaryButton(
          text: 'Continue',
          onPressed: isEnabled ? onPressed : null,
          padding: EdgeInsets.symmetric(vertical: 16.h),
          borderRadius: 100,
        ),
      ),
    );
  }
}
