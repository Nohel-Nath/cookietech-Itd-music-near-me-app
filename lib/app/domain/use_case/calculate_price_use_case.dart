  
import 'package:music_near_me/app/data/datasource/remote/model/request/calculate_price_request.dart';
import 'package:music_near_me/app/domain/model/calculate_price.dart';
import 'package:music_near_me/app/domain/repository/calculate_price_repository.dart';



class CalculatePriceUseCase {
  final CalculatePriceRepository _calculatePriceRepository;

  CalculatePriceUseCase(this._calculatePriceRepository);

  /// Execute the use case to calculate booking price
  ///
  /// Returns [CalculatePrice] containing price breakdown
  /// Throws [NetworkException] if request fails
  Future<CalculatePrice> execute({
    required String listingId,
    required DateTime startDateTime,
    required DateTime endDateTime,
  }) async {
    return await _calculatePriceRepository.calculatePrice(CalculatePriceRequest.fromDateTime(
      listingId: listingId,
      startDateTime: startDateTime,
      endDateTime: endDateTime,
    ));
  }

} 