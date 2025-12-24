import 'package:music_near_me/app/data/datasource/remote/calculate_price_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/calculate_price_request.dart';
import 'package:music_near_me/app/data/mappers/calculate_price_response_mapper.dart';
import 'package:music_near_me/app/domain/model/calculate_price.dart';
import 'package:music_near_me/app/domain/repository/calculate_price_repository.dart';

class CalculatePriceRepositoryImpl implements CalculatePriceRepository {
  final CalculatePriceRemoteDatasource _remoteDatasource;

  CalculatePriceRepositoryImpl(this._remoteDatasource);

  @override
  Future<CalculatePrice> calculatePrice(CalculatePriceRequest request) async {
    final response = await _remoteDatasource.calculatePrice(request);
    return response.toCalculatePrice();
  }
} 