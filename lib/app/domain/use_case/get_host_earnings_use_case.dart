import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/earnings.dart';
import 'package:music_near_me/app/domain/repository/payments_repository.dart';


class GetHostEarningsUseCase {
  late final PaymentsRepository _paymentsRepository;

  GetHostEarningsUseCase() {
    _paymentsRepository = inject<PaymentsRepository>();
  }

  /// Get host earnings for last 7 days
  ///
  /// Returns [Earnings] containing earnings data for the last 7 days
  /// Throws [NetworkException] if request fails
  Future<Earnings> execute() async {
    return await _paymentsRepository.getHostEarningsLast7Days();
  }
}
