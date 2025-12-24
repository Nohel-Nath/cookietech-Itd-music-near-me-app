
import 'package:music_near_me/app/domain/model/earnings.dart';

abstract class PaymentsRepository {
  /// Get host earnings for last 7 days
  Future<Earnings> getHostEarningsLast7Days();
}
