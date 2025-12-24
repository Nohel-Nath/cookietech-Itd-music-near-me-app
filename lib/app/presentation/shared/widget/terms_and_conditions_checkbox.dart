
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TermsAndConditionsCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;
  final VoidCallback onTermsTapped;

  const TermsAndConditionsCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    required this.onTermsTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(
          value: value,
          onChanged: onChanged,
          activeColor: context.color.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(dimen_4.r),
          ),
        ),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: context.textTheme.bodyLarge,
              children: [
                const TextSpan(text: 'Agree with '),
                TextSpan(
                  text: 'Terms & Condition',
                  style: context.textTheme.bodyLarge?.copyWith(
                    color: context.color.primary,
                    decoration: TextDecoration.underline,
                  ),
                  recognizer: TapGestureRecognizer()..onTap = onTermsTapped,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
} 