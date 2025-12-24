
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

const double _kBorderRadius = 8.0;

class CustomFormField extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final String? initialValue;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final bool obscureText; // For password visibility
  final int? maxLines;
  final int? minLines;
  final ValueChanged<String>? onChanged;
  final String? Function(String?)? validator; // For TextFormField compatibility
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final VoidCallback? onEditingComplete;
  final bool readOnly;
  final AutovalidateMode? autovalidateMode;
  final Key? formFieldKey;
  final Color fillColor;
  final Color borderColor;
  final TextStyle? hintStyle;

  const CustomFormField({
    super.key,
    this.controller,
    this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.keyboardType,
    this.obscureText = false,
    this.readOnly = false,
    this.maxLines,
    this.minLines,
    this.onChanged,
    this.validator, // Make sure to use TextFormField if you pass this
    this.focusNode,
    this.textInputAction,
    this.onEditingComplete,
    this.initialValue,
    this.autovalidateMode,
    this.formFieldKey,
    this.fillColor = Colors.white,
    this.borderColor = Colors.transparent,
    this.hintStyle,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      key: formFieldKey,
      initialValue: initialValue,
      validator: validator,
      autovalidateMode: autovalidateMode,
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      maxLines: maxLines,
      minLines: minLines,
      style: context.textTheme.bodyMedium?.copyWith(
        fontSize: 16.sp,
        color: context.color.tertiary,
      ),
      readOnly: readOnly,
      onChanged: onChanged,
      focusNode: focusNode,
      textInputAction: textInputAction,
      onEditingComplete: onEditingComplete,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle:
            hintStyle ??
            context.textTheme.bodyLarge?.copyWith(
              fontSize: 16.sp,
              color: context.color.tertiary.withValues(alpha: 0.6),
            ),
        errorStyle: context.textTheme.bodyMedium?.copyWith(
          fontSize: 14.sp,
          color: Colors.red,
        ),
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: fillColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_kBorderRadius.r),
          borderSide: BorderSide(
            color: context.color.primary.withValues(alpha: 0.3),
            width: 1.5,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_kBorderRadius.r),
          borderSide: BorderSide(
            color: context.color.primary.withValues(alpha: 0.3),
            width: 1.5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_kBorderRadius.r),
          borderSide: BorderSide(color: context.color.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_kBorderRadius.r),
          borderSide: const BorderSide(color: Colors.red, width: 1.0),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_kBorderRadius.r),
          borderSide: const BorderSide(color: Colors.red, width: 1.5),
        ),
        contentPadding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
      ),
    );
  }
}
