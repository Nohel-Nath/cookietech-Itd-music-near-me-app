import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:music_near_me/app/utlis/context_ext.dart';


const double _kBorderRadius = 8.0;

class DropDownTextField<T> extends FormField<T> {
  DropDownTextField({
    super.key,
    String? hintText,
    TextStyle? hintStyle,
    required List<DropdownMenuItem<T>> items,
    T? value,
    ValueChanged<T?>? onChanged,
    Widget? prefixIcon,
    super.validator,
    EdgeInsetsGeometry? contentPadding,
  }) : super(
          initialValue: value,
          builder: (FormFieldState<T> field) {
            final hasError = field.hasError;
            
            // Determine border color based on state
            Color borderColor;
            if (hasError) {
              borderColor = field.context.color.error;
            } else {
              borderColor = field.context.color.primary.withValues(alpha: 0.3);
            }

            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(_kBorderRadius.r),
                boxShadow: [
                  BoxShadow(
                    color: (Color.lerp(field.context.color.primary, Colors.white, 0.3) ?? field.context.color.primary).withValues(alpha: 0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: InputDecorator(
                decoration: InputDecoration(
                  hintText: value == null ? hintText : null,
                  hintStyle: hintStyle ?? field.context.textTheme.bodyLarge?.copyWith(
                    fontSize: 16.sp,
                    color: field.context.color.tertiary.withValues(alpha: 0.6),
                  ),
                  prefixIcon: prefixIcon,
                  filled: true,
                  fillColor: Colors.white,
                  errorText: field.errorText,
                  errorStyle: field.context.textTheme.bodyMedium?.copyWith(
                    fontSize: 14.sp,
                    color: field.context.color.error,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(_kBorderRadius.r),
                    borderSide: BorderSide(
                      color: borderColor,
                      width: 1.5,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(_kBorderRadius.r),
                    borderSide: BorderSide(
                      color: borderColor,
                      width: 1.5,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(_kBorderRadius.r),
                    borderSide: BorderSide(
                      color: field.context.color.primary,
                      width: 2.0,
                    ),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(_kBorderRadius.r),
                    borderSide: BorderSide(
                      color: field.context.color.error,
                      width: 1.5,
                    ),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(_kBorderRadius.r),
                    borderSide: BorderSide(
                      color: field.context.color.error,
                      width: 2.0,
                    ),
                  ),
                  contentPadding: contentPadding ?? EdgeInsets.symmetric(
                    vertical: 16.h,
                    horizontal: 16.w,
                  ),
                ),
                child: DropdownButton<T>(
                  value: field.value,
                  items: items,
                  onChanged: (value) {
                    field.didChange(value);
                    if (onChanged != null) {
                      onChanged(value);
                    }
                  },
                  style: field.context.textTheme.bodyMedium?.copyWith(
                    fontSize: 16.sp,
                    color: field.context.color.tertiary,
                  ),
                  icon: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: field.context.color.tertiary.withValues(alpha: 0.6),
                    size: 20.sp,
                  ),
                  isExpanded: true,
                  isDense: true, // Changed to true to match TextFormField height
                  dropdownColor: Colors.white,
                  underline: const SizedBox.shrink(),
                  alignment: Alignment.centerLeft,
                  hint: hintText != null && field.value == null 
                      ? Text(
                          hintText, 
                          style: hintStyle ?? field.context.textTheme.bodyLarge?.copyWith(
                            fontSize: 16.sp,
                            color: field.context.color.tertiary.withValues(alpha: 0.6),
                          ),
                        )
                      : null,
                ),
              ),
            );
          },
        );
} 