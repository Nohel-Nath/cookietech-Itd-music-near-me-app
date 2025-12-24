import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class ListingAvailability extends Equatable {
  final TimeOfDay startTime;
  final TimeOfDay endTime;
  final bool is247Available;

  const ListingAvailability({
    required this.startTime,
    required this.endTime,
    this.is247Available = false,
  });

  @override
  List<Object?> get props => [startTime, endTime, is247Available];

  ListingAvailability copyWith({
    TimeOfDay? startTime,
    TimeOfDay? endTime,
    bool? is247Available,
  }) {
    return ListingAvailability(
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      is247Available: is247Available ?? this.is247Available,
    );
  }

  // Default availability: 6:00 AM to 10:00 PM
  const ListingAvailability.defaultAvailability()
      : startTime = const TimeOfDay(hour: 6, minute: 0),
        endTime = const TimeOfDay(hour: 22, minute: 0),
        is247Available = false;

  // Validation
  bool get isValid => is247Available || _isStartTimeBeforeEndTime();

  bool _isStartTimeBeforeEndTime() {
    final startMinutes = startTime.hour * 60 + startTime.minute;
    final endMinutes = endTime.hour * 60 + endTime.minute;
    
    // Start time must be at least 30 minutes before end time for a meaningful parking duration
    return startMinutes < endMinutes && (endMinutes - startMinutes) >= 30;
  }

  // Get the time difference in minutes
  int get durationInMinutes {
    final startMinutes = startTime.hour * 60 + startTime.minute;
    final endMinutes = endTime.hour * 60 + endTime.minute;
    return endMinutes - startMinutes;
  }

  // Validation message helper
  String? get validationMessage {
    if (is247Available) return null;
    
    final startMinutes = startTime.hour * 60 + startTime.minute;
    final endMinutes = endTime.hour * 60 + endTime.minute;
    
    if (startMinutes >= endMinutes) {
      return 'Start time must be before end time';
    }
    
    if ((endMinutes - startMinutes) < 30) {
      return 'Minimum parking duration should be 30 minutes';
    }
    
    return null;
  }

  // Helper methods for display
  String get startTimeFormatted => _formatTimeOfDay(startTime);
  String get endTimeFormatted => _formatTimeOfDay(endTime);

  String _formatTimeOfDay(TimeOfDay time) {
    final hour = time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    final displayHour = hour == 0 ? 12 : hour;
    return '$displayHour:$minute $period';
  }

  @override
  String toString() {
    if (is247Available) {
      return 'ParkingAvailability(24/7 Available)';
    }
    return 'ParkingAvailability(startTime: $startTimeFormatted, endTime: $endTimeFormatted)';
  }
}
