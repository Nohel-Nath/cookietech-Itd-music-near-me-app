import 'package:equatable/equatable.dart';

class DashboardStats extends Equatable {
  final int totalListings;
  final int activeListings;
  final int totalBookings;
  final int completedBookings;
  final double totalEarnings;
  final double averageEarningsPerBooking;

  const DashboardStats({
    required this.totalListings,
    required this.activeListings,
    required this.totalBookings,
    required this.completedBookings,
    required this.totalEarnings,
    required this.averageEarningsPerBooking,
  });

  @override
  List<Object?> get props => [
        totalListings,
        activeListings,
        totalBookings,
        completedBookings,
        totalEarnings,
        averageEarningsPerBooking,
      ];

  /// Get formatted total earnings for display
  String get formattedTotalEarnings {
    return '\$${totalEarnings.toStringAsFixed(0)}';
  }

  /// Get formatted average earnings per booking for display
  String get formattedAverageEarnings {
    return '\$${averageEarningsPerBooking.toStringAsFixed(0)}';
  }

  /// Calculate completion rate as percentage
  double get completionRate {
    if (totalBookings == 0) return 0.0;
    return (completedBookings / totalBookings) * 100;
  }

  /// Get formatted completion rate
  String get formattedCompletionRate {
    return '${completionRate.toStringAsFixed(1)}%';
  }

  /// Calculate active listings rate as percentage
  double get activeListingsRate {
    if (totalListings == 0) return 0.0;
    return (activeListings / totalListings) * 100;
  }

  /// Get formatted active listings rate
  String get formattedActiveListingsRate {
    return '${activeListingsRate.toStringAsFixed(1)}%';
  }
}
