class BookingTime {
  final DateTime? startDateTime;
  final DateTime? endDateTime;

  const BookingTime({
    this.startDateTime,
    this.endDateTime,
  });

  /// Creates an empty booking time
  const BookingTime.empty()
      : startDateTime = null,
        endDateTime = null;

  /// Creates a copy with updated values
  BookingTime copyWith({
    DateTime? startDateTime,
    DateTime? endDateTime,
  }) {
    return BookingTime(
      startDateTime: startDateTime ?? this.startDateTime,
      endDateTime: endDateTime ?? this.endDateTime,
    );
  }

  /// Checks if any booking time is selected
  bool get hasAnySelection => startDateTime != null || endDateTime != null;

  /// Checks if start date time is selected
  bool get hasStartSelection => startDateTime != null;

  /// Checks if end date time is selected
  bool get hasEndSelection => endDateTime != null;

  /// Checks if both start and end date times are selected
  bool get isComplete => startDateTime != null && endDateTime != null;

  /// Gets formatted date string for start date
  String? get startDateFormatted {
    if (startDateTime == null) return null;
    final months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    final weekdays = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    
    final day = startDateTime!.day;
    final month = months[startDateTime!.month - 1];
    final weekday = weekdays[startDateTime!.weekday - 1];
    
    return '$day $month,$weekday';
  }

  /// Gets formatted time string for start time
  String? get startTimeFormatted {
    if (startDateTime == null) return null;
    final hour = startDateTime!.hour;
    final minute = startDateTime!.minute;
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    final minuteStr = minute.toString().padLeft(2, '0');
    
    return '$displayHour:$minuteStr $period';
  }

  /// Gets formatted date string for end date
  String? get endDateFormatted {
    if (endDateTime == null) return null;
    final months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    final weekdays = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    
    final day = endDateTime!.day;
    final month = months[endDateTime!.month - 1];
    final weekday = weekdays[endDateTime!.weekday - 1];
    
    return '$day $month,$weekday';
  }

  /// Gets formatted time string for end time
  String? get endTimeFormatted {
    if (endDateTime == null) return null;
    final hour = endDateTime!.hour;
    final minute = endDateTime!.minute;
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    final minuteStr = minute.toString().padLeft(2, '0');
    
    return '$displayHour:$minuteStr $period';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BookingTime &&
          runtimeType == other.runtimeType &&
          startDateTime == other.startDateTime &&
          endDateTime == other.endDateTime;

  @override
  int get hashCode =>
      startDateTime.hashCode ^
      endDateTime.hashCode;

  @override
  String toString() {
    return 'BookingTime(startDateTime: $startDateTime, endDateTime: $endDateTime)';
  }
}
