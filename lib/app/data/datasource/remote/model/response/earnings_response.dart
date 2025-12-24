class EarningsResponse {
  final EarningsPeriod period;
  final EarningsData earnings;

  EarningsResponse({
    required this.period,
    required this.earnings,
  });

  factory EarningsResponse.fromJson(Map<String, dynamic> json) {
    return EarningsResponse(
      period: EarningsPeriod.fromJson(json['period'] as Map<String, dynamic>),
      earnings: EarningsData.fromJson(json['earnings'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'period': period.toJson(),
      'earnings': earnings.toJson(),
    };
  }
}

class EarningsPeriod {
  final String startDate;
  final String endDate;
  final int days;

  EarningsPeriod({
    required this.startDate,
    required this.endDate,
    required this.days,
  });

  factory EarningsPeriod.fromJson(Map<String, dynamic> json) {
    return EarningsPeriod(
      startDate: json['start_date'] as String,
      endDate: json['end_date'] as String,
      days: json['days'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'start_date': startDate,
      'end_date': endDate,
      'days': days,
    };
  }
}

class EarningsData {
  final int totalBookings;
  final double totalEarnings;
  final double sevenDaysEarnings;
  final List<DailyEarning> dailyBreakdown;
  final double totalFees;

  EarningsData({
    required this.totalBookings,
    required this.totalEarnings,
    required this.sevenDaysEarnings,
    required this.dailyBreakdown,
    required this.totalFees,
  });

  factory EarningsData.fromJson(Map<String, dynamic> json) {
    return EarningsData(
      totalBookings: json['total_bookings'] as int,
      totalEarnings: (json['total_earnings'] as num).toDouble(),
      sevenDaysEarnings: (json['seven_days_earnings'] as num).toDouble(),
      dailyBreakdown: (json['daily_breakdown'] as List)
          .map((e) => DailyEarning.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalFees: (json['total_fees'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total_bookings': totalBookings,
      'total_earnings': totalEarnings,
      'seven_days_earnings': sevenDaysEarnings,
      'daily_breakdown': dailyBreakdown.map((e) => e.toJson()).toList(),
      'total_fees': totalFees,
    };
  }
}

class DailyEarning {
  final String date;
  final double earnings;

  DailyEarning({
    required this.date,
    required this.earnings,
  });

  factory DailyEarning.fromJson(Map<String, dynamic> json) {
    return DailyEarning(
      date: json['date'] as String,
      earnings: (json['earnings'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'earnings': earnings,
    };
  }
}
