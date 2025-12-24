import 'package:music_near_me/app/data/datasource/remote/payments_datasource.dart';
import 'package:music_near_me/app/data/mappers/earnings_response_mapper.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/earnings.dart';
import 'package:music_near_me/app/domain/repository/payments_repository.dart';

class PaymentsRepositoryImpl extends PaymentsRepository {
  late final PaymentsRemoteDatasource _remoteDatasource = inject<PaymentsRemoteDatasource>();

  @override
  Future<Earnings> getHostEarningsLast7Days() async {
    final response = await _remoteDatasource.getHostEarningsLast7Days();
    return response.toEarnings();
  }
}
