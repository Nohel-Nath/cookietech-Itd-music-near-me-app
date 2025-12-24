import 'package:equatable/equatable.dart';

class TimeBreakdown extends Equatable {
  final int months;
  final int weeks;
  final int days;
  final int hours;

  const TimeBreakdown({
    required this.months,
    required this.weeks,
    required this.days,
    required this.hours,
  });

  factory TimeBreakdown.fromJson(Map<String, dynamic> json) {
    return TimeBreakdown(
      months: (json['months'] as num?)?.toInt() ?? 0,
      weeks: (json['weeks'] as num?)?.toInt() ?? 0,
      days: (json['days'] as num?)?.toInt() ?? 0,
      hours: (json['hours'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'months': months,
      'weeks': weeks,
      'days': days,
      'hours': hours,
    };
  }

  @override
  List<Object?> get props => [months, weeks, days, hours];

  @override
  String toString() {
    return 'TimeBreakdown(months: $months, weeks: $weeks, days: $days, hours: $hours)';
  }

  /// Check if breakdown has any non-zero values
  bool get hasBreakdown {
    return months > 0 || weeks > 0 || days > 0 || hours > 0;
  }

  /// Get total duration in a human-readable format
  String get formattedDuration {
    final List<String> parts = [];
    
    if (months > 0) parts.add('$months month${months == 1 ? '' : 's'}');
    if (weeks > 0) parts.add('$weeks week${weeks == 1 ? '' : 's'}');
    if (days > 0) parts.add('$days day${days == 1 ? '' : 's'}');
    if (hours > 0) parts.add('$hours hour${hours == 1 ? '' : 's'}');
    
    if (parts.isEmpty) return '0 hours';
    if (parts.length == 1) return parts.first;
    if (parts.length == 2) return '${parts[0]} and ${parts[1]}';
    
    return '${parts.sublist(0, parts.length - 1).join(', ')}, and ${parts.last}';
  }

  TimeBreakdown copyWith({
    int? months,
    int? weeks,
    int? days,
    int? hours,
  }) {
    return TimeBreakdown(
      months: months ?? this.months,
      weeks: weeks ?? this.weeks,
      days: days ?? this.days,
      hours: hours ?? this.hours,
    );
  }
}