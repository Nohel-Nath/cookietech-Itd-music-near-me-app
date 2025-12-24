import 'package:flutter/material.dart';

import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_text_field.dart';


class DateTextField extends FormField<DateTime> {
  DateTextField({
    super.key,
    String? hintText,
    DateTime? selectedDate,
    DateTime? initialDate,
    ValueChanged<DateTime?>? onDateChanged,
    DateTime? firstDate,
    DateTime? lastDate,
    super.validator,
  }) : super(
          initialValue: selectedDate,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          builder: (FormFieldState<DateTime> field) {
            final controller = TextEditingController();
            controller.text =field.value != null ? _formatDate(field.value!) : '';
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: field.context,
                      initialDate: field.value ?? selectedDate ?? initialDate ?? DateTime(2000, 1, 1),
                      firstDate: firstDate ?? DateTime(1900),
                      lastDate: lastDate ?? DateTime.now(),
                    );
                    if (picked != null) {
                      field.didChange(picked);
                      onDateChanged?.call(picked);
                    }
                  },
                  child: AbsorbPointer(
                    child: CustomFormField(
                      controller: controller,
                      readOnly: true,
                      // initialValue: field.value != null ? _formatDate(field.value!) : '',
                      prefixIcon: Icon(Icons.calendar_month_outlined, color: field.context.color.outline),
                      hintText: hintText,
                      validator: (_) => field.errorText,
                    ),
                  ),
                ),
              ],
            );
          },
        );

  static String _formatDate(DateTime date) {
    return "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }
} 