import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

class DatePickerSection extends StatelessWidget {
  final PickerDateRange selectedDateRange;
  final void Function(DateRangePickerSelectionChangedArgs args) onDateSelectionChanged;

  const DatePickerSection({
    super.key,
    required this.selectedDateRange,
    required this.onDateSelectionChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 24.w),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: context.color.tertiary.withValues(alpha: 0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12.0,
            offset: const Offset(0, 4),
            spreadRadius: 0,
          ),
        ],
      ),
      child: SfDateRangePicker(
        key: ValueKey(selectedDateRange.toString()),
        onSelectionChanged: onDateSelectionChanged,
        backgroundColor: Colors.white,
        selectionTextStyle: context.textTheme.bodyMedium?.copyWith(
          color: context.color.onPrimary,
          fontWeight: FontWeight.w600,
        ),
        selectionMode: DateRangePickerSelectionMode.range,
        initialSelectedRange: selectedDateRange,
        monthViewSettings: DateRangePickerMonthViewSettings(
          firstDayOfWeek: 1, // Monday as first day
          weekendDays: const [6, 7], // Saturday and Sunday
          viewHeaderStyle: DateRangePickerViewHeaderStyle(
            textStyle: context.textTheme.bodySmall?.copyWith(
              color: context.color.onSurfaceVariant,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        rangeSelectionColor: context.color.primaryContainer.withOpacity(0.3),
        selectionColor: context.color.primary,
        todayHighlightColor: context.color.primary,
        headerStyle: DateRangePickerHeaderStyle(
          textAlign: TextAlign.center,
          backgroundColor: context.color.primaryContainer,
          textStyle: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: context.color.onSurface,
          ),
        ),
        monthCellStyle: DateRangePickerMonthCellStyle(
          textStyle: context.textTheme.bodyMedium?.copyWith(
            color: context.color.onSurface,
          ),
          todayTextStyle: context.textTheme.bodyMedium?.copyWith(
            color: context.color.primary,
            fontWeight: FontWeight.w600,
          ),
          disabledDatesTextStyle: context.textTheme.bodyMedium?.copyWith(
            color: context.color.onSurface.withOpacity(0.38),
          ),
        ),
        yearCellStyle: DateRangePickerYearCellStyle(
          textStyle: context.textTheme.bodyMedium?.copyWith(
            color: context.color.onSurface,
          ),
          todayTextStyle: context.textTheme.bodyMedium?.copyWith(
            color: context.color.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
        enablePastDates: false, // Disable past dates
        showNavigationArrow: true,
        navigationDirection: DateRangePickerNavigationDirection.horizontal,
        navigationMode: DateRangePickerNavigationMode.snap,
      ),
    );
  }
}
