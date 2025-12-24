/// Utility class for handling DateTime conversions between UTC and local time
class DateTimeutlis {
  /// Converts a UTC DateTime string to local DateTime
  /// Returns current time if parsing fails
  static DateTime utcStringToLocal(String? utcString) {
    if (utcString == null || utcString.isEmpty) {
      return DateTime.now();
    }
    
    try {
      final utcDateTime = DateTime.parse(utcString);
      return utcDateTime.toLocal();
    } catch (e) {
      return DateTime.now();
    }
  }

  /// Converts a UTC DateTime object to local DateTime
  /// Returns current time if input is null
  static DateTime utcToLocal(DateTime? utcDateTime) {
    if (utcDateTime == null) {
      return DateTime.now();
    }
    
    return utcDateTime.toLocal();
  }

  /// Converts a local DateTime to UTC DateTime
  static DateTime localToUtc(DateTime localDateTime) {
    return localDateTime.toUtc();
  }

  /// Converts a local DateTime to UTC ISO string for API requests
  static String localToUtcString(DateTime localDateTime) {
    return localDateTime.toUtc().toIso8601String();
  }

  /// Safely parses any datetime type (String, DateTime, Timestamp) to local DateTime
  /// Handles Firestore Timestamps and other dynamic types
  /// Returns current time if parsing fails
  static DateTime parseToLocal(dynamic dateTimeValue) {
    try {
      if (dateTimeValue == null) return DateTime.now();
      
      // If it's already a DateTime, convert to local time
      if (dateTimeValue is DateTime) {
        return dateTimeValue.toLocal();
      }
      
      // If it's a string, parse it and convert to local time
      if (dateTimeValue is String) {
        if (dateTimeValue.isEmpty) return DateTime.now();
        final utcDateTime = DateTime.parse(dateTimeValue);
        return utcDateTime.toLocal();
      }
      
      // If it's a Timestamp object (from Firestore), convert to local DateTime
      if (dateTimeValue.runtimeType.toString().contains('Timestamp')) {
        final dateTime = dateTimeValue.toDate() as DateTime;
        return dateTime.toLocal();
      }
      
      return DateTime.now();
    } catch (e) {
      return DateTime.now();
    }
  }

  /// Formats a UTC string to a local DateTime with null safety
  /// Returns null if input is null, otherwise returns local DateTime
  static DateTime? utcStringToLocalNullable(String? utcString) {
    if (utcString == null || utcString.isEmpty) {
      return null;
    }
    
    try {
      final utcDateTime = DateTime.parse(utcString);
      return utcDateTime.toLocal();
    } catch (e) {
      return null;
    }
  }

  /// Converts a nullable DateTime to UTC string for API requests
  /// Returns null if input is null
  static String? localToUtcStringNullable(DateTime? localDateTime) {
    if (localDateTime == null) {
      return null;
    }
    
    return localDateTime.toUtc().toIso8601String();
  }

  /// Safely parses any datetime type to local DateTime with nullable result
  /// Returns null if input is null or parsing fails
  static DateTime? parseToLocalNullable(dynamic dateTimeValue) {
    try {
      if (dateTimeValue == null) return null;
      
      // If it's already a DateTime, convert to local time
      if (dateTimeValue is DateTime) {
        return dateTimeValue.toLocal();
      }
      
      // If it's a string, parse it and convert to local time
      if (dateTimeValue is String) {
        if (dateTimeValue.isEmpty) return null;
        final utcDateTime = DateTime.parse(dateTimeValue);
        return utcDateTime.toLocal();
      }
      
      // If it's a Timestamp object (from Firestore), convert to local DateTime
      if (dateTimeValue.runtimeType.toString().contains('Timestamp')) {
        final dateTime = dateTimeValue.toDate() as DateTime;
        return dateTime.toLocal();
      }
      
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Formats a local DateTime to a readable date string
  /// Example: "Sep 14, 2025" or "2025-09-14"
  static String formatLocalDate(DateTime localDateTime, {bool shortFormat = false}) {
    if (shortFormat) {
      return '${localDateTime.year}-${localDateTime.month.toString().padLeft(2, '0')}-${localDateTime.day.toString().padLeft(2, '0')}';
    } else {
      const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 
                     'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
      return '${months[localDateTime.month - 1]} ${localDateTime.day}, ${localDateTime.year}';
    }
  }

  /// Gets the day of week from a local DateTime
  /// Returns abbreviated day name (Mon, Tue, etc.)
  static String getDayOfWeek(DateTime localDateTime) {
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return days[localDateTime.weekday - 1];
  }
}
