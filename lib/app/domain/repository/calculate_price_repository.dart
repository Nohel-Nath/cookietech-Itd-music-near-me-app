import 'package:music_near_me/app/data/datasource/remote/model/request/calculate_price_request.dart';
import 'package:music_near_me/app/domain/model/calculate_price.dart';

abstract class CalculatePriceRepository {
  /// Calculate booking price based on listing, dates, and optional vehicle
  ///
  /// Returns [CalculatePrice] containing price breakdown
  /// Throws [NetworkException] if request fails
  Future<CalculatePrice> calculatePrice(CalculatePriceRequest request);
}
