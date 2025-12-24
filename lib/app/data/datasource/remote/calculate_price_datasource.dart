  
import 'package:music_near_me/app/data/datasource/remote/base_datasource_impl.dart';
import 'package:music_near_me/app/data/datasource/remote/end_points.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/calculate_price_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/calculate_price_response.dart';


abstract class CalculatePriceRemoteDatasource {
  /// Calculate booking price based on listing, dates, and optional vehicle
  ///
  /// Returns [CalculatePriceResponse] containing price breakdown
  /// Throws [NetworkException] if request fails
  Future<CalculatePriceResponse> calculatePrice(CalculatePriceRequest request);
}

class CalculatePriceRemoteDatasourceImpl extends BaseDatasourceImpl implements CalculatePriceRemoteDatasource {
  @override
  Future<CalculatePriceResponse> calculatePrice(CalculatePriceRequest request) async {
    return await client.post<CalculatePriceResponse>(
      ApiRoutes.bookings.calculatePrice,
      data: request.toJson(),
      parser: (data) => CalculatePriceResponse.fromJson(data),
    );
  }
} 