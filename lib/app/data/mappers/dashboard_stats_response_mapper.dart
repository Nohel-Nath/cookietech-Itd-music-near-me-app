import 'package:music_near_me/app/data/datasource/remote/model/response/dashboard_stats_response.dart';
import 'package:music_near_me/app/domain/model/dashboard_stats.dart';


extension DashboardStatsResponseMapper on DashboardStatsResponse {
  DashboardStats toDashboardStats() {
    return DashboardStats(
      totalListings: totalListings,
      activeListings: activeListings,
      totalBookings: totalBookings,
      completedBookings: completedBookings,
      totalEarnings: totalEarnings,
      averageEarningsPerBooking: averageEarningsPerBooking,
    );
  }
}
