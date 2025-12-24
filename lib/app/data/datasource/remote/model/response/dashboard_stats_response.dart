class DashboardStatsResponse {
  final int totalListings;
  final int activeListings;
  final int totalBookings;
  final int completedBookings;
  final double totalEarnings;
  final double averageEarningsPerBooking;

  DashboardStatsResponse({
    required this.totalListings,
    required this.activeListings,
    required this.totalBookings,
    required this.completedBookings,
    required this.totalEarnings,
    required this.averageEarningsPerBooking,
  });

  factory DashboardStatsResponse.fromJson(Map<String, dynamic> json) {
    return DashboardStatsResponse(
      totalListings: json['total_listings'] as int,
      activeListings: json['active_listings'] as int,
      totalBookings: json['total_bookings'] as int,
      completedBookings: json['completed_bookings'] as int,
      totalEarnings: (json['total_earnings'] as num).toDouble(),
      averageEarningsPerBooking: (json['average_earnings_per_booking'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total_listings': totalListings,
      'active_listings': activeListings,
      'total_bookings': totalBookings,
      'completed_bookings': completedBookings,
      'total_earnings': totalEarnings,
      'average_earnings_per_booking': averageEarningsPerBooking,
    };
  }

  @override
  String toString() {
    return 'DashboardStatsResponse('
        'totalListings: $totalListings, '
        'activeListings: $activeListings, '
        'totalBookings: $totalBookings, '
        'completedBookings: $completedBookings, '
        'totalEarnings: $totalEarnings, '
        'averageEarningsPerBooking: $averageEarningsPerBooking)';
  }
}
