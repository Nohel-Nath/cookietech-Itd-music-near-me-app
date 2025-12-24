class LineItemsResponse {
  final double monthly;
  final double weekly;
  final double daily;
  final double hourly;

  const LineItemsResponse({
    required this.monthly,
    required this.weekly,
    required this.daily,
    required this.hourly,
  });

  factory LineItemsResponse.fromJson(Map<String, dynamic> json) {
    return LineItemsResponse(
      monthly: (json['monthly'] as num?)?.toDouble() ?? 0.0,
      weekly: (json['weekly'] as num?)?.toDouble() ?? 0.0,
      daily: (json['daily'] as num?)?.toDouble() ?? 0.0,
      hourly: (json['hourly'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'monthly': monthly,
      'weekly': weekly,
      'daily': daily,
      'hourly': hourly,
    };
  }

  @override
  String toString() {
    return 'LineItemsResponse(monthly: $monthly, weekly: $weekly, daily: $daily, hourly: $hourly)';
  }
}