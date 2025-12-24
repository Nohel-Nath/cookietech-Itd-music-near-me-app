
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:intl/intl.dart';

class HomeDateTimeSelector extends StatefulWidget {
  final DateTime? checkInDateTime;
  final DateTime? checkOutDateTime;
  final Function(DateTime?)? onCheckInChanged;
  final Function(DateTime?)? onCheckOutChanged;

  const HomeDateTimeSelector({
    super.key,
    this.checkInDateTime,
    this.checkOutDateTime,
    this.onCheckInChanged,
    this.onCheckOutChanged,
  });

  @override
  State<HomeDateTimeSelector> createState() => _HomeDateTimeSelectorState();
}

class _HomeDateTimeSelectorState extends State<HomeDateTimeSelector> {
  DateTime? _checkInDate;
  DateTime? _checkOutDate;
  TimeOfDay? _checkInTime;
  TimeOfDay? _checkOutTime;

  @override
  void initState() {
    super.initState();
    if (widget.checkInDateTime != null) {
      _checkInDate = widget.checkInDateTime;
      _checkInTime = TimeOfDay.fromDateTime(widget.checkInDateTime!);
    }
    if (widget.checkOutDateTime != null) {
      _checkOutDate = widget.checkOutDateTime;
      _checkOutTime = TimeOfDay.fromDateTime(widget.checkOutDateTime!);
    }
  }

  void _showDatePicker(BuildContext context, bool isCheckIn) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          title: Row(
            children: [
              Icon(
                isCheckIn ? Icons.login : Icons.logout,
                color: context.color.primary,
                size: 20.sp,
              ),
              SizedBox(width: 8.w),
              Text(
                isCheckIn ? 'Check-in Date' : 'Check-out Date',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: context.color.primary,
                ),
              ),
            ],
          ),
          contentPadding: EdgeInsets.all(dimen_16.w),
          content: SizedBox(
            height: 280.h,
            width: 280.w,
            child: SfDateRangePicker(
              onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
                if (args.value is DateTime) {
                  final selectedDate = args.value as DateTime;
                  setState(() {
                    if (isCheckIn) {
                      _checkInDate = selectedDate;
                    } else {
                      _checkOutDate = selectedDate;
                    }
                  });
                  Navigator.of(context).pop();
                  _updateDateTime(isCheckIn);
                }
              },
              selectionMode: DateRangePickerSelectionMode.single,
              initialSelectedDate: isCheckIn ? _checkInDate : _checkOutDate,
              minDate: DateTime.now(),
              maxDate: DateTime.now().add(const Duration(days: 365)),
              selectionColor: context.color.primary,
              todayHighlightColor: context.color.primary,
              selectionTextStyle: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
              monthCellStyle: DateRangePickerMonthCellStyle(
                todayTextStyle: TextStyle(
                  color: context.color.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _showTimePicker(BuildContext context, bool isCheckIn) async {
    final TimeOfDay? selectedTime = await showTimePicker(
      context: context,
      initialTime: isCheckIn 
          ? (_checkInTime ?? TimeOfDay.now()) 
          : (_checkOutTime ?? TimeOfDay.now()),
    );

    if (selectedTime != null) {
      setState(() {
        if (isCheckIn) {
          _checkInTime = selectedTime;
        } else {
          _checkOutTime = selectedTime;
        }
      });
      _updateDateTime(isCheckIn);
    }
  }

  void _updateDateTime(bool isCheckIn) {
    if (isCheckIn && _checkInDate != null && _checkInTime != null) {
      final dateTime = DateTime(
        _checkInDate!.year,
        _checkInDate!.month,
        _checkInDate!.day,
        _checkInTime!.hour,
        _checkInTime!.minute,
      );
      widget.onCheckInChanged?.call(dateTime);
    } else if (!isCheckIn && _checkOutDate != null && _checkOutTime != null) {
      final dateTime = DateTime(
        _checkOutDate!.year,
        _checkOutDate!.month,
        _checkOutDate!.day,
        _checkOutTime!.hour,
        _checkOutTime!.minute,
      );
      widget.onCheckOutChanged?.call(dateTime);
    }
  }

  void _showCombinedDateTimePicker(BuildContext context, bool isCheckIn) async {
    // First show date picker
    _showDatePicker(context, isCheckIn);
    
    // Then show time picker if date was selected
    if ((isCheckIn && _checkInDate != null) || (!isCheckIn && _checkOutDate != null)) {
      await Future.delayed(const Duration(milliseconds: 300));
      _showTimePicker(context, isCheckIn);
    }
  }

  Widget _buildDateTimeCard({
    required String title,
    required DateTime? date,
    required TimeOfDay? time,
    required bool isCheckIn,
  }) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: dimen_10.w,
          vertical: dimen_8.h,
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white,
              context.color.primary.withOpacity(0.02),
            ],
          ),
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: context.color.primary.withOpacity(0.12),
              blurRadius: 12,
              offset: const Offset(0, 4),
              spreadRadius: -2,
            ),
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
          border: Border.all(
            color: context.color.primary.withOpacity(0.15),
            width: 1.5,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title with icon
            Row(
              children: [
                Icon(
                  isCheckIn ? Icons.login : Icons.logout,
                  size: 12.sp,
                  color: context.color.primary,
                ),
                SizedBox(width: 4.w),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w600,
                    color: context.color.primary,
                  ),
                ),
              ],
            ),
            SizedBox(height: dimen_6.h),
            
            // Combined Date and Time in single row
            GestureDetector(
              onTap: () => _showCombinedDateTimePicker(context, isCheckIn),
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: dimen_8.w,
                  vertical: dimen_8.h,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      context.color.primary.withOpacity(0.08),
                      context.color.primary.withOpacity(0.03),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: context.color.primary.withOpacity(0.25),
                    width: 1,
                  ),
                ),
                child: Column(
                  children: [
                    // Date row
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today,
                          size: 12.sp,
                          color: context.color.primary,
                        ),
                        SizedBox(width: 6.w),
                        Expanded(
                          child: Text(
                            date != null
                                ? DateFormat('MMM dd').format(date)
                                : 'Date',
                            style: TextStyle(
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w500,
                              color: context.color.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    // Time row
                    Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          size: 12.sp,
                          color: context.color.primary,
                        ),
                        SizedBox(width: 6.w),
                        Expanded(
                          child: Text(
                            time != null
                                ? time.format(context)
                                : 'Time',
                            style: TextStyle(
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w500,
                              color: context.color.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      padding: EdgeInsets.symmetric(horizontal: dimen_16.w).copyWith(
        bottom: dimen_16.h,
      ),
      child: Row(
        children: [
          _buildDateTimeCard(
            title: 'Check-in',
            date: _checkInDate,
            time: _checkInTime,
            isCheckIn: true,
          ),
          SizedBox(width: 8.w),
          _buildDateTimeCard(
            title: 'Check-out',
            date: _checkOutDate,
            time: _checkOutTime,
            isCheckIn: false,
          ),
        ],
      ),
    );
  }
}