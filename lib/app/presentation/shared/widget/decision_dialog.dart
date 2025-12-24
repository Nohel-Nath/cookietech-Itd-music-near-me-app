import 'package:flutter/material.dart';
  
import 'package:music_near_me/app/presentation/shared/widget/primary_button.dart';
import 'package:music_near_me/app/presentation/shared/widget/outlined_danger_button.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class DecisionDialog extends StatelessWidget {
  final String title;
  final String description;
  final String positiveButtonText;
  final String negativeButtonText;
  final VoidCallback onPositivePressed;
  final VoidCallback onNegativePressed;
  final bool isDestructive;
  final Color? positiveButtonColor;
  final Color? negativeButtonColor;

  const DecisionDialog({
    super.key,
    required this.title,
    required this.description,
    required this.positiveButtonText,
    required this.negativeButtonText,
    required this.onPositivePressed,
    required this.onNegativePressed,
    this.isDestructive = false,
    this.positiveButtonColor,
    this.negativeButtonColor,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(dimen_16),
      ),
      child: Padding(
        padding: EdgeInsets.all(dimen_24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: context.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: dimen_16.h),
            Text(
              description,
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.color.onSurfaceVariant,
              ),
            ),
            SizedBox(height: dimen_24.h),
            Row(
              children: [
                Expanded(
                  child: OutlinedDangerButton(
                    onPressed: onNegativePressed,
                    text: negativeButtonText,
                    borderRadius: 100,
                  ),
                ),
                SizedBox(width: dimen_16.w),
                Expanded(
                  child: PrimaryButton(
                    onPressed: onPositivePressed,
                    text: positiveButtonText,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Extension method to show the dialog
extension DecisionDialogExtension on BuildContext {
  Future<bool?> showDecisionDialog({
    required String title,
    required String description,
    required String positiveButtonText,
    required String negativeButtonText,
    required VoidCallback onPositivePressed,
    required VoidCallback onNegativePressed,
    bool isDestructive = false,
    Color? positiveButtonColor,
    Color? negativeButtonColor,
  }) {
    return showDialog<bool>(
      context: this,
      builder: (context) => DecisionDialog(
        title: title,
        description: description,
        positiveButtonText: positiveButtonText,
        negativeButtonText: negativeButtonText,
        onPositivePressed: () {
          context.pop(true);
          onPositivePressed();
        },
        onNegativePressed: () {
          context.pop(false);
          onNegativePressed();
        },
        isDestructive: isDestructive,
        positiveButtonColor: positiveButtonColor,
        negativeButtonColor: negativeButtonColor,
      ),
    );
  }
} 