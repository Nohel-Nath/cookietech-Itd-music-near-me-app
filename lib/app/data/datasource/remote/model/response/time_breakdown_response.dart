class TimeBreakdownResponse {
  final int months;
  final int weeks;
  final int days;
  final int hours;

  const TimeBreakdownResponse({
    required this.months,
    required this.weeks,
    required this.days,
    required this.hours,
  });

  factory TimeBreakdownResponse.fromJson(Map<String, dynamic> json) {
    return TimeBreakdownResponse(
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
  String toString() {
    return 'TimeBreakdownResponse(months: $months, weeks: $weeks, days: $days, hours: $hours)';
  }
}