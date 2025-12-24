
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ExitTimeSection extends StatelessWidget {
  final List<String> exitTimes;
  final int selectedExitTimeIndex;
  final void Function(int) onTimeSelected;
  final DateTime? endDate;
  final bool isSameDay;
  final int selectedArrivalTimeIndex;

  const ExitTimeSection({
    super.key,
    required this.exitTimes,
    required this.selectedExitTimeIndex,
    required this.onTimeSelected,
    required this.endDate,
    required this.isSameDay,
    required this.selectedArrivalTimeIndex,
  });

  String _formatDate(DateTime? date) {
    if (date == null) return 'No date';
    
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));
    final dateOnly = DateTime(date.year, date.month, date.day);
    
    if (dateOnly == today) {
      return 'Today';
    } else if (dateOnly == tomorrow) {
      return 'Tomorrow';
    } else {
      final monthNames = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
      ];
      final month = monthNames[date.month - 1];
      final day = date.day;
      return '$month $day';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Exit Time Header
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Exit Time',
                    style: context.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                      fontSize: 18.sp,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: context.color.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Text(
                      _formatDate(endDate),
                      style: context.textTheme.bodySmall?.copyWith(
                        color: context.color.primary,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  if (isSameDay) ...[
                    SizedBox(width: 16.w),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                      decoration: BoxDecoration(
                        color: context.color.error.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Text(
                        'Must be after arrival',
                        style: context.textTheme.bodySmall?.copyWith(
                          color: context.color.error,
                          fontSize: 10.sp,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              
              SizedBox(height: 16.h),
            ],
          ),
        ),
        
        // Exit Time Grid
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              childAspectRatio: 2.2,
            ),
            itemCount: exitTimes.length,
            itemBuilder: (context, index) {
              final isSelected = selectedExitTimeIndex == index;
              final isDisabled = isSameDay && index < selectedArrivalTimeIndex;
              
              return GestureDetector(
                onTap: () {
                  if (isDisabled) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Exit time must be after arrival time for same day bookings'),
                        backgroundColor: Colors.red,
                      ),
                    );
                    return;
                  }
                  onTimeSelected(index);
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: isSelected 
                        ? context.color.primary 
                        : isDisabled 
                            ? Colors.grey.shade200 
                            : Colors.transparent,
                    border: isDisabled
                        ? Border.all(color: Colors.grey.shade300, width: 0.5)
                        : Border.all(color: context.color.primary, width: 0.5),
                  ),
                  child: Center(
                    child: Text(
                      exitTimes[index],
                      style: context.textTheme.bodySmall?.copyWith(
                        color: isSelected 
                            ? Colors.white 
                            : isDisabled 
                                ? Colors.grey.shade400 
                                : Colors.black87,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                        fontSize: 12.sp,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
