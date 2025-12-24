
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/presentation/modules/booking/widgets/date_picker_section.dart';
import 'package:music_near_me/app/presentation/modules/booking/widgets/continue_button_section.dart';
import 'package:music_near_me/app/presentation/modules/parking_details/models/booking_date.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_app_bar.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

class BookingBottomSheet extends StatefulWidget {
  final BookingDate? initialBookingDate;
  final bool is247Available;
  final String? defaultAvailabilityStartTime;
  final String? defaultAvailabilityEndTime;

  const BookingBottomSheet({
    super.key,
    this.initialBookingDate,
    this.is247Available = true,
    this.defaultAvailabilityStartTime,
    this.defaultAvailabilityEndTime,
  });

  static Future<BookingDate?> show(
    BuildContext context,
    Listing listing, {
    BookingDate? initialBookingDate,
  }) {
    return showModalBottomSheet<BookingDate>(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.color.surface,
      useSafeArea: true,
      builder: (BuildContext context) {
        return BookingBottomSheet(
          initialBookingDate: initialBookingDate,
          is247Available: listing.is247Available,
          defaultAvailabilityStartTime: listing.defaultAvailabilityStartTime,
          defaultAvailabilityEndTime: listing.defaultAvailabilityEndTime,
        );
      },
    );
  }

  @override
  State<BookingBottomSheet> createState() => _BookingBottomSheetState();
}

class _BookingBottomSheetState extends State<BookingBottomSheet> {
  late TimeOfDay selectedArrivalTime;
  late TimeOfDay selectedExitTime;
  late PickerDateRange selectedDateRange;

  late int startHour;
  late int endHour;

  @override
  void initState() {
    super.initState();
    _parseAvailableHours();

    if (widget.initialBookingDate != null) {
      _initializeWithBookingDate(widget.initialBookingDate!);
    } else {
      _setDefaultTimes();
      final now = DateTime.now();
      selectedDateRange = PickerDateRange(
        now.add(const Duration(hours: 1)),
        now.add(const Duration(hours: 3)),
      );
    }
  }

  void _parseAvailableHours() {
    if (widget.is247Available) {
      startHour = 0;
      endHour = 23;
    } else {
      final startTime = widget.defaultAvailabilityStartTime ?? '00:00';
      final endTime = widget.defaultAvailabilityEndTime ?? '23:59';
      
      startHour = _parseTimeStringToHour(startTime);
      endHour = _parseTimeStringToHour(endTime);
    }
  }

  int _parseTimeStringToHour(String timeString) {
    try {
      final parts = timeString.split(':');
      if (parts.length >= 2) {
        return int.parse(parts[0]);
      }
    } catch (e) {
      // Return default if parsing fails
    }
    return 0;
  }

  void _initializeWithBookingDate(BookingDate bookingDate) {
    selectedDateRange = PickerDateRange(
      bookingDate.startDateTime,
      bookingDate.endDateTime,
    );

    selectedArrivalTime = _parseTimeStringToTimeOfDay(bookingDate.arrivalTime);
    selectedExitTime = _parseTimeStringToTimeOfDay(bookingDate.exitTime);
  }

  void _setDefaultTimes() {
    final now = DateTime.now();
    final nextHour = now.add(const Duration(hours: 1));
    final exitTime = nextHour.add(const Duration(hours: 2));

    selectedArrivalTime = TimeOfDay(
      hour: nextHour.hour,
      minute: 0,
    );
    selectedExitTime = TimeOfDay(
      hour: exitTime.hour,
      minute: 0,
    );
  }

  bool _isSameDay() {
    final startDate = selectedDateRange.startDate;
    final endDate = selectedDateRange.endDate;

    if (startDate == null || endDate == null) return false;

    return startDate.year == endDate.year &&
        startDate.month == endDate.month &&
        startDate.day == endDate.day;
  }

  bool _isDateRangeComplete() {
    final startDate = selectedDateRange.startDate;
    final endDate = selectedDateRange.endDate;
    return startDate != null && endDate != null;
  }

  bool _isValidDateTime() {
    if (!_isDateRangeComplete()) return false;

    final startDate = selectedDateRange.startDate!;
    final endDate = selectedDateRange.endDate!;
    final now = DateTime.now();

    // Create full DateTime objects for comparison
    final arrivalDateTime = DateTime(
      startDate.year,
      startDate.month,
      startDate.day,
      selectedArrivalTime.hour,
      selectedArrivalTime.minute,
    );

    final exitDateTime = DateTime(
      endDate.year,
      endDate.month,
      endDate.day,
      selectedExitTime.hour,
      selectedExitTime.minute,
    );

    // Check if arrival time is in the past
    if (arrivalDateTime.isBefore(now)) {
      return false;
    }

    // Check if exit time is after arrival time
    if (exitDateTime.isBefore(arrivalDateTime) || exitDateTime.isAtSameMomentAs(arrivalDateTime)) {
      return false;
    }

    return true;
  }

  void _validateAndAdjustTimes() {
    if (!_isDateRangeComplete()) return;

    final startDate = selectedDateRange.startDate!;
    final endDate = selectedDateRange.endDate!;
    final now = DateTime.now();

    // Create arrival DateTime
    final arrivalDateTime = DateTime(
      startDate.year,
      startDate.month,
      startDate.day,
      selectedArrivalTime.hour,
      selectedArrivalTime.minute,
    );

    // If arrival is in the past, adjust to next available time
    if (arrivalDateTime.isBefore(now)) {
      final nextValidTime = now.add(const Duration(minutes: 30));
      setState(() {
        selectedArrivalTime = TimeOfDay(
          hour: nextValidTime.hour,
          minute: nextValidTime.minute,
        );
      });
    }

    // Create exit DateTime
    final exitDateTime = DateTime(
      endDate.year,
      endDate.month,
      endDate.day,
      selectedExitTime.hour,
      selectedExitTime.minute,
    );

    // Ensure exit is after arrival
    final adjustedArrivalDateTime = DateTime(
      startDate.year,
      startDate.month,
      startDate.day,
      selectedArrivalTime.hour,
      selectedArrivalTime.minute,
    );

    if (exitDateTime.isBefore(adjustedArrivalDateTime) || exitDateTime.isAtSameMomentAs(adjustedArrivalDateTime)) {
      final minExitTime = adjustedArrivalDateTime.add(const Duration(hours: 1));
      setState(() {
        selectedExitTime = TimeOfDay(
          hour: minExitTime.hour,
          minute: minExitTime.minute,
        );
      });
    }
  }

  void _onDateSelectionChanged(DateRangePickerSelectionChangedArgs args) {
    setState(() {
      selectedDateRange = args.value as PickerDateRange;
    });
    _validateAndAdjustTimes();
  }

  String get selectedArrivalTimeString => _formatTimeOfDayToString(selectedArrivalTime);
  String get selectedExitTimeString => _formatTimeOfDayToString(selectedExitTime);

  String _formatDateForDisplay(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  void _onContinuePressed() {
    if (!_isValidDateTime()) {
      String message = 'Please check your date and time selection';
      
      final startDate = selectedDateRange.startDate;
      if (startDate != null) {
        final arrivalDateTime = DateTime(
          startDate.year,
          startDate.month,
          startDate.day,
          selectedArrivalTime.hour,
          selectedArrivalTime.minute,
        );
        
        if (arrivalDateTime.isBefore(DateTime.now())) {
          message = 'Arrival time cannot be in the past';
        } else {
          final endDate = selectedDateRange.endDate!;
          final exitDateTime = DateTime(
            endDate.year,
            endDate.month,
            endDate.day,
            selectedExitTime.hour,
            selectedExitTime.minute,
          );
          
          if (exitDateTime.isBefore(arrivalDateTime) || exitDateTime.isAtSameMomentAs(arrivalDateTime)) {
            message = 'Exit time must be after arrival time';
          }
        }
      }
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final startDate = selectedDateRange.startDate!;
    final endDate = selectedDateRange.endDate!;
    final arrivalTime = selectedArrivalTimeString;
    final exitTime = selectedExitTimeString;

    final dateRangeString =
        '${_formatDateForDisplay(startDate)}, $arrivalTime to ${_formatDateForDisplay(endDate)}, $exitTime';

    final bookingDate = BookingDate.fromBookingInfo(
      startDate: startDate,
      endDate: endDate,
      arrivalTime: arrivalTime,
      exitTime: exitTime,
      formattedDateRange: dateRangeString,
    );

    context.pop(bookingDate);
  }

  Widget _buildCompactTimePicker({
    required String title,
    required TimeOfDay selectedTime,
    required void Function(TimeOfDay) onTimeSelected,
    required IconData icon,
    required Color color,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () async {
            final TimeOfDay? pickedTime = await showTimePicker(
              context: context,
              initialTime: selectedTime,
              builder: (context, child) {
                return Theme(
                  data: Theme.of(context).copyWith(
                    timePickerTheme: TimePickerThemeData(
                      backgroundColor: Colors.white,
                      hourMinuteShape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        side: BorderSide(color: color),
                      ),
                      dayPeriodBorderSide: BorderSide(color: color),
                      dayPeriodColor: color.withValues(alpha: 0.1),
                      dayPeriodTextColor: color,
                      dialHandColor: color,
                      dialBackgroundColor: color.withValues(alpha: 0.1),
                      hourMinuteColor: color.withValues(alpha: 0.1),
                      hourMinuteTextColor: color,
                    ),
                  ),
                  child: child!,
                );
              },
            );
            
            if (pickedTime != null) {
              onTimeSelected(pickedTime);
            }
          },
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: 12.w,
              vertical: 12.h,
            ),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              border: Border.all(
                color: color.withValues(alpha: 0.3),
                width: 1.5,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 14.sp,
                  color: color,
                ),
                SizedBox(width: 8.w),
                Text(
                  _formatTimeOfDayToString(selectedTime),
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  TimeOfDay _parseTimeStringToTimeOfDay(String timeString) {
    final parts = timeString.split(' ');
    final timePart = parts[0];
    final period = parts[1];
    
    final timeParts = timePart.split(':');
    int hour = int.parse(timeParts[0]);
    final minute = int.parse(timeParts[1]);
    
    if (period == 'PM' && hour != 12) {
      hour += 12;
    } else if (period == 'AM' && hour == 12) {
      hour = 0;
    }
    
    return TimeOfDay(hour: hour, minute: minute);
  }

  String _formatTimeOfDayToString(TimeOfDay timeOfDay) {
    final hour = timeOfDay.hourOfPeriod;
    final minute = timeOfDay.minute;
    final period = timeOfDay.period == DayPeriod.am ? 'AM' : 'PM';
    final displayHour = hour == 0 ? 12 : hour;
    
    return '${displayHour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} $period';
  }

  Widget _buildIncompleteDateMessage() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(32.w),
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: context.color.tertiary.withValues(alpha: 0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8.0,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 60.w,
            height: 60.h,
            decoration: BoxDecoration(
              color: context.color.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Icon(
              Icons.calendar_today_outlined,
              size: 30.sp,
              color: context.color.primary,
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            'Select Date Range',
            style: context.textTheme.titleMedium?.copyWith(
              color: context.color.tertiary,
              fontWeight: FontWeight.w600,
              fontSize: 16.sp,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Please select your arrival and exit dates above to continue with time selection',
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.color.outline,
              fontSize: 14.sp,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        centerTitle: true,
        title: 'Book a slot',
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.only(bottom: 20.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 24.h),
                  DatePickerSection(
                    selectedDateRange: selectedDateRange,
                    onDateSelectionChanged: _onDateSelectionChanged,
                  ),

                  SizedBox(height: 24.h),

                  if (_isDateRangeComplete()) ...[
                    // Horizontal Time Selection Container
                    Container(
                      padding: EdgeInsets.all(20.w),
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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Section title
                          Row(
                            children: [
                              Container(
                                padding: EdgeInsets.all(6.w),
                                decoration: BoxDecoration(
                                  color: context.color.primary.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                                child: Icon(
                                  Icons.schedule,
                                  size: 16.sp,
                                  color: context.color.primary,
                                ),
                              ),
                              SizedBox(width: 10.w),
                              Text(
                                'Select Times',
                                style: context.textTheme.titleMedium?.copyWith(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                  color: context.color.tertiary,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 20.h),
                          
                          // Horizontal time pickers
                          Row(
                            children: [
                              // Arrival Time
                              Expanded(
                                child: _buildCompactTimePicker(
                                  title: 'Arrival',
                                  selectedTime: selectedArrivalTime,
                                  onTimeSelected: (timeOfDay) {
                                    setState(() {
                                      selectedArrivalTime = timeOfDay;
                                    });
                                    _validateAndAdjustTimes();
                                  },
                                  icon: Icons.login,
                                  color: context.color.primary,
                                ),
                              ),
                              
                              // Separator with arrow
                              Container(
                                margin: EdgeInsets.symmetric(horizontal: 12.w),
                                padding: EdgeInsets.all(8.w),
                               color: Colors.transparent,
                                child: Icon(
                                  Icons.arrow_forward,
                                  size: 16.sp,
                                  color: context.color.primary,
                                ),
                              ),
                              
                              // Exit Time
                              Expanded(
                                child: _buildCompactTimePicker(
                                  title: 'Exit',
                                  selectedTime: selectedExitTime,
                                  onTimeSelected: (timeOfDay) {
                                    setState(() {
                                      selectedExitTime = timeOfDay;
                                    });
                                    _validateAndAdjustTimes();
                                  },
                                  icon: Icons.logout,
                                  color: context.color.tertiary,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ] else ...[
                    _buildIncompleteDateMessage(),
                  ],

                  SizedBox(height: 40.h),
                ],
              ),
            ),
          ),

          ContinueButtonSection(
            onPressed: _onContinuePressed,
            isEnabled: _isDateRangeComplete() && _isValidDateTime(),
          ),
        ],
      ),
    );
  }
}
