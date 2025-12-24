import 'package:equatable/equatable.dart';
import 'package:music_near_me/app/utlis/date_time_utils.dart';

class Earnings extends Equatable {
  final int totalBookings;
  final double totalEarnings;
  final double sevenDaysEarnings;
  final List<DailyEarning> dailyBreakdown;
  final double totalFees;

  const Earnings({
    required this.totalBookings,
    required this.totalEarnings,
    required this.sevenDaysEarnings,
    required this.dailyBreakdown,
    required this.totalFees,
  });

  @override
  List<Object?> get props => [
        totalBookings,
        totalEarnings,
        sevenDaysEarnings,
        dailyBreakdown,
        totalFees,
      ];

  /// Get earnings values for chart display (last 7 days)
  List<double> get chartValues {
    // Reverse the list to show chronological order (oldest to newest)
    return dailyBreakdown.reversed.map((e) => e.earnings).toList();
  }

  /// Get formatted seven days earnings
  String get formattedSevenDaysEarnings {
    return '\$${sevenDaysEarnings.toStringAsFixed(0)}';
  }

  /// Calculate percentage change from previous period
  String get weeklyPercentageChange {
    if (dailyBreakdown.length < 7) return '+0%';
    
    // Calculate current week vs previous week (simplified)
    final currentWeekTotal = sevenDaysEarnings;
    final previousWeekEstimate = totalEarnings - sevenDaysEarnings;
    
    if (previousWeekEstimate <= 0) return '+0%';
    
    final change = ((currentWeekTotal - previousWeekEstimate) / previousWeekEstimate * 100);
    final sign = change >= 0 ? '+' : '';
    return '$sign${change.toStringAsFixed(0)}%';
  }
}

class DailyEarning extends Equatable {
  final DateTime localDate; // Store as local DateTime instead of string
  final double earnings;

  const DailyEarning({
    required this.localDate,
    required this.earnings,
  });

  @override
  List<Object?> get props => [localDate, earnings];

  /// Get formatted earnings for display
  String get formattedEarnings {
    return '\$${earnings.toStringAsFixed(0)}';
  }

  /// Get day of week from local date
  String get dayOfWeek {

    return DateTimeutlis.getDayOfWeek(localDate);

  }

  /// Get formatted date string for display (short format)
  String get formattedDate {

    return DateTimeutlis.formatLocalDate(localDate, shortFormat: true);

    

  }

  /// Get formatted date string for display (readable format)
  String get formattedDateReadable {

    return DateTimeutlis.formatLocalDate(localDate, shortFormat: false);

  

  }
}
