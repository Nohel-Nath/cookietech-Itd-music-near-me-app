import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';

class TypingIndicatorWidget extends StatelessWidget {
  final String userName;

  const TypingIndicatorWidget({
    super.key,
    required this.userName,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: dimen_16.w,
        vertical: dimen_8.h,
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: dimen_16.r,
            backgroundColor: context.color.primary,
            child: Text(
              userName.isNotEmpty 
                  ? userName[0].toUpperCase() 
                  : 'U',
              style: context.textTheme.bodySmall?.copyWith(
                color: context.color.onPrimary,
                fontSize: dimen_12.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(width: dimen_8.w),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: dimen_16.w,
              vertical: dimen_12.h,
            ),
            decoration: BoxDecoration(
              color: context.color.surfaceContainerHighest,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(dimen_18.r),
                topRight: Radius.circular(dimen_18.r),
                bottomLeft: Radius.circular(dimen_8.r),
                bottomRight: Radius.circular(dimen_18.r),
              ),
              boxShadow: [
                BoxShadow(
                  color: context.color.shadow.withAlpha(25), // 10% opacity
                  blurRadius: 4,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '$userName is typing',
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.color.onSurfaceVariant,
                    fontSize: dimen_10.sp,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                SizedBox(width: dimen_8.w),
                const _TypingDot(index: 0),
                SizedBox(width: dimen_2.w),
                const _TypingDot(index: 1),
                SizedBox(width: dimen_2.w),
                const _TypingDot(index: 2),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TypingDot extends StatelessWidget {
  final int index;

  const _TypingDot({required this.index});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 600 + (index * 100)),
      tween: Tween(begin: 0.0, end: 1.0),
      builder: (context, value, child) {
        final animatedValue = (value + (index * 0.3)) % 1;
        final opacity = (0.3 + (0.7 * (1 - (animatedValue - 0.5).abs() * 2))).clamp(0.3, 1.0);
        
        return AnimatedContainer(
          duration: const Duration(milliseconds: 100),
          width: dimen_4.w,
          height: dimen_4.w,
          decoration: BoxDecoration(
            color: context.color.primary.withValues(alpha: opacity),
            shape: BoxShape.circle,
          ),
        );
      },
    );
  }
}
