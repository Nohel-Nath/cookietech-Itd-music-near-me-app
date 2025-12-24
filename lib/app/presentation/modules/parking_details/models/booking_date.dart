import 'package:equatable/equatable.dart';

class BookingDate extends Equatable {
  final DateTime startDateTime;
  final DateTime endDateTime;
  final String formattedDateRange;
  final String arrivalTime;
  final String exitTime;

  const BookingDate({
    required this.startDateTime,
    required this.endDateTime,
    required this.formattedDateRange,
    required this.arrivalTime,
    required this.exitTime,
  });

  /// Creates a BookingData instance from the raw booking information
  factory BookingDate.fromBookingInfo({
    required DateTime startDate,
    required DateTime endDate,
    required String arrivalTime,
    required String exitTime,
    required String formattedDateRange,
  }) {
    // Create start DateTime by combining start date with arrival time
    final startDateTime = DateTime(
      startDate.year,
      startDate.month,
      startDate.day,
      _parseTimeString(arrivalTime).hour,
      _parseTimeString(arrivalTime).minute,
    );

    // Create end DateTime by combining end date with exit time
    final endDateTime = DateTime(
      endDate.year,
      endDate.month,
      endDate.day,
      _parseTimeString(exitTime).hour,
      _parseTimeString(exitTime).minute,
    );

    return BookingDate(
      startDateTime: startDateTime,
      endDateTime: endDateTime,
      formattedDateRange: formattedDateRange,
      arrivalTime: arrivalTime,
      exitTime: exitTime,
    );
  }

  /// Parse time string (e.g., "9:00 AM") to DateTime
  static DateTime _parseTimeString(String timeString) {
    final parts = timeString.split(' ');
    final timePart = parts[0];
    final period = parts[1];

    final timeComponents = timePart.split(':');
    final hour = int.parse(timeComponents[0]);
    final minute = timeComponents.length > 1 ? int.parse(timeComponents[1]) : 0;

    int adjustedHour = hour;
    if (period == 'PM' && hour != 12) {
      adjustedHour = hour + 12;
    } else if (period == 'AM' && hour == 12) {
      adjustedHour = 0;
    }

    return DateTime(2024, 1, 1, adjustedHour, minute);
  }

  /// Get duration in hours between start and end DateTime
  double get durationInHours {
    return endDateTime.difference(startDateTime).inMinutes / 60.0;
  }

  /// Get duration in minutes between start and end DateTime
  int get durationInMinutes {
    return endDateTime.difference(startDateTime).inMinutes;
  }

  /// Check if the booking is for the same day
  bool get isSameDay {
    return startDateTime.year == endDateTime.year &&
           startDateTime.month == endDateTime.month &&
           startDateTime.day == endDateTime.day;
  }

  /// Get formatted duration string
  String get formattedDuration {
    final hours = durationInHours;
    if (hours < 1) {
      return '$durationInMinutes minutes';
    } else if (hours == hours.toInt()) {
      final hourCount = hours.toInt();
      return '$hourCount hour${hourCount == 1 ? '' : 's'}';
    } else {
      final wholeHours = hours.toInt();
      final remainingMinutes = (hours - wholeHours) * 60;
      if (remainingMinutes == 0) {
        return '$wholeHours hour${wholeHours == 1 ? '' : 's'}';
      } else {
        return '${wholeHours}h ${remainingMinutes.toInt()}m';
      }
    }
  }

  /// Get formatted start date and time
  String get formattedStartDateTime {
    return '${startDateTime.day}/${startDateTime.month}/${startDateTime.year} at ${_formatTimeForDisplay(startDateTime)}';
  }

  /// Get formatted end date and time
  String get formattedEndDateTime {
    return '${endDateTime.day}/${endDateTime.month}/${endDateTime.year} at ${_formatTimeForDisplay(endDateTime)}';
  }

  /// Format time for display (e.g., "9:00 AM")
  String _formatTimeForDisplay(DateTime dateTime) {
    final hour = dateTime.hour;
    final minute = dateTime.minute;
    
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    final displayMinute = minute.toString().padLeft(2, '0');
    
    return '$displayHour:$displayMinute $period';
  }

  @override
  List<Object?> get props => [
        startDateTime,
        endDateTime,
        formattedDateRange,
        arrivalTime,
        exitTime,
      ];

  @override
  String toString() {
    return 'BookingData(startDateTime: $startDateTime, endDateTime: $endDateTime, duration: $formattedDuration)';
  }

  /// Create a copy of this object with updated values
  BookingDate copyWith({
    DateTime? startDateTime,
    DateTime? endDateTime,
    String? formattedDateRange,
    String? arrivalTime,
    String? exitTime,
  }) {
    return BookingDate(
      startDateTime: startDateTime ?? this.startDateTime,
      endDateTime: endDateTime ?? this.endDateTime,
      formattedDateRange: formattedDateRange ?? this.formattedDateRange,
      arrivalTime: arrivalTime ?? this.arrivalTime,
      exitTime: exitTime ?? this.exitTime,
    );
  }
} 