
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/dashboard_stats.dart';
import 'package:music_near_me/app/domain/repository/listing_repository.dart';



class GetDashboardStatsUseCase {
  late final ListingRepository _listingRepository;

  GetDashboardStatsUseCase() {
    _listingRepository = inject<ListingRepository>();
  }

  /// Get host dashboard statistics
  ///
  /// Returns [DashboardStats] containing dashboard metrics
  /// Throws [NetworkException] if request fails
  Future<DashboardStats> execute() async {
    return await _listingRepository.getHostDashboardStats();
  }
}
