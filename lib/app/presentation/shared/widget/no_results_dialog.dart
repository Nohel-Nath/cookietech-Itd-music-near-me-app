import 'package:flutter/material.dart';

import 'package:music_near_me/app/presentation/shared/widget/primary_button.dart';
import 'package:music_near_me/app/presentation/shared/widget/secondary_button.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';


import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class NoResultsDialog extends StatelessWidget {
  final String title;
  final String description;
  final VoidCallback onGoHome;
  final VoidCallback? onCancel;
  final bool showCancelButton;
  final bool showTryAnotherButton;
  final VoidCallback? onTryAnother;

  const NoResultsDialog({
    super.key,
    required this.title,
    required this.description,
    required this.onGoHome,
    this.onCancel,
    this.showCancelButton = true,
    this.showTryAnotherButton = false,
    this.onTryAnother,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(dimen_16.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(dimen_24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon
            Container(
              width: 64.w,
              height: 64.h,
              decoration: BoxDecoration(
                color: context.color.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.search_off,
                size: 32.sp,
                color: context.color.primary,
              ),
            ),
            SizedBox(height: dimen_20.h),
            
            // Title
            Text(
              title,
              style: context.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: context.color.onSurface,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: dimen_12.h),
            
            // Description
            Text(
              description,
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.color.onSurfaceVariant,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: dimen_24.h),
            
            // Buttons
            Column(
              children: [
                if (showTryAnotherButton) ...[
                  SizedBox(
                    width: double.infinity,
                    child: PrimaryButton(
                      onPressed: onTryAnother ?? () => context.pop(),
                      text: 'Try Another',
                    ),
                  ),
                ] else ...[
                  SizedBox(
                    width: double.infinity,
                    child: PrimaryButton(
                      onPressed: () {
                        context.pop();
                        onGoHome();
                      },
                      text: 'Back to Dashboard',
                    ),
                  ),
                ],
                if (showCancelButton) ...[
                  SizedBox(height: dimen_12.h),
                  SizedBox(
                    width: double.infinity,
                    child: SecondaryButton(
                      onPressed: onCancel ?? () => context.pop(),
                      child: Text(
                        'Cancel',
                        style: context.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

