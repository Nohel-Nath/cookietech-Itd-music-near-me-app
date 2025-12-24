import 'package:music_near_me/app/data/datasource/remote/base_datasource_impl.dart';
import 'package:music_near_me/app/data/datasource/remote/end_points.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/earnings_response.dart';



abstract class PaymentsRemoteDatasource {
  /// Get host earnings for last 7 days
  ///
  /// Returns [EarningsResponse] containing earnings data
  /// Throws [NetworkException] if request fails
  Future<EarningsResponse> getHostEarningsLast7Days();
}

class PaymentsRemoteDatasourceImpl extends BaseDatasourceImpl implements PaymentsRemoteDatasource {
  @override
  Future<EarningsResponse> getHostEarningsLast7Days() async {
    return await client.get<EarningsResponse>(
      ApiRoutes.payments.getHostEarningsLast7Days,
      parser: (data) => EarningsResponse.fromJson(data as Map<String, dynamic>),
    );
  }
}
