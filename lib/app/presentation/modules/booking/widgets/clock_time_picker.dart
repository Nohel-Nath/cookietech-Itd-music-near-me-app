import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:music_near_me/app/utlis/context_ext.dart';

class ClockTimePicker extends StatefulWidget {
  final List<String> availableTimes;
  final int selectedTimeIndex;
  final Function(int) onTimeSelected;
  final String title;
  final Color? primaryColor;

  const ClockTimePicker({
    super.key,
    required this.availableTimes,
    required this.selectedTimeIndex,
    required this.onTimeSelected,
    required this.title,
    this.primaryColor,
  });

  @override
  State<ClockTimePicker> createState() => _ClockTimePickerState();
}

class _ClockTimePickerState extends State<ClockTimePicker> {
  @override
  Widget build(BuildContext context) {
    final primaryColor = widget.primaryColor ?? context.color.primary;
    
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: context.color.outline.withValues(alpha: 0.2),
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
          // Title
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(6.w),
                decoration: BoxDecoration(
                  color: primaryColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Icon(
                  Icons.access_time,
                  size: 16.sp,
                  color: primaryColor,
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                widget.title,
                style: context.textTheme.titleMedium?.copyWith(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: context.color.tertiary,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          
          // Clock UI
          Center(
            child: SizedBox(
              width: 280.w,
              height: 280.h,
              child: Stack(
                children: [
                  // Clock face background
                  Container(
                    width: 280.w,
                    height: 280.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: context.color.surface,
                      border: Border.all(
                        color: context.color.outline.withValues(alpha: 0.2),
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 20.0,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                  ),
                  
                  // Center dot
                  Positioned(
                    left: 135.w,
                    top: 135.h,
                    child: Container(
                      width: 10.w,
                      height: 10.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: primaryColor,
                      ),
                    ),
                  ),
                  
                  // Time markers
                  ...List.generate(widget.availableTimes.length, (index) {
                    final angle = (index * 2 * math.pi) / widget.availableTimes.length;
                    final radius = 120.w;
                    final x = 140.w + radius * math.cos(angle - math.pi / 2);
                    final y = 140.h + radius * math.sin(angle - math.pi / 2);
                    final isSelected = index == widget.selectedTimeIndex;
                    
                    return Positioned(
                      left: x - 25.w,
                      top: y - 25.h,
                      child: GestureDetector(
                        onTap: () => widget.onTimeSelected(index),
                        child: Container(
                          width: 50.w,
                          height: 50.h,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isSelected 
                                ? primaryColor 
                                : Colors.white,
                            border: Border.all(
                              color: isSelected 
                                  ? primaryColor 
                                  : context.color.outline.withValues(alpha: 0.3),
                              width: 2,
                            ),
                            boxShadow: isSelected ? [
                              BoxShadow(
                                color: primaryColor.withValues(alpha: 0.3),
                                blurRadius: 8.0,
                                offset: const Offset(0, 2),
                              ),
                            ] : [],
                          ),
                          child: Center(
                            child: Text(
                              _formatTimeForClock(widget.availableTimes[index]),
                              style: TextStyle(
                                color: isSelected ? Colors.white : context.color.tertiary,
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w600,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                  
                  // Selected time indicator line
                  if (widget.availableTimes.isNotEmpty) ...[
                    CustomPaint(
                      size: Size(280.w, 280.h),
                      painter: ClockHandPainter(
                        selectedIndex: widget.selectedTimeIndex,
                        totalItems: widget.availableTimes.length,
                        color: primaryColor,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          
          SizedBox(height: 20.h),
          
          // Selected time display
          Center(
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: 20.w,
                vertical: 12.h,
              ),
              decoration: BoxDecoration(
                color: primaryColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: primaryColor.withValues(alpha: 0.2),
                  width: 1,
                ),
              ),
              child: Text(
                widget.availableTimes.isNotEmpty 
                    ? widget.availableTimes[widget.selectedTimeIndex]
                    : 'No time selected',
                style: TextStyle(
                  color: primaryColor,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  String _formatTimeForClock(String time) {
    // Convert "10:00 AM" to "10A" for better fit in clock
    final parts = time.split(' ');
    if (parts.length == 2) {
      final timePart = parts[0].split(':')[0];
      final period = parts[1][0]; // Just 'A' or 'P'
      return '$timePart$period';
    }
    return time;
  }
}

class ClockHandPainter extends CustomPainter {
  final int selectedIndex;
  final int totalItems;
  final Color color;

  ClockHandPainter({
    required this.selectedIndex,
    required this.totalItems,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (totalItems == 0) return;
    
    final center = Offset(size.width / 2, size.height / 2);
    final angle = (selectedIndex * 2 * math.pi) / totalItems;
    final handLength = size.width * 0.35;
    
    final handEnd = Offset(
      center.dx + handLength * math.cos(angle - math.pi / 2),
      center.dy + handLength * math.sin(angle - math.pi / 2),
    );
    
    final paint = Paint()
      ..color = color
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    
    canvas.drawLine(center, handEnd, paint);
  }

  @override
  bool shouldRepaint(ClockHandPainter oldDelegate) {
    return oldDelegate.selectedIndex != selectedIndex ||
           oldDelegate.totalItems != totalItems ||
           oldDelegate.color != color;
  }
}
