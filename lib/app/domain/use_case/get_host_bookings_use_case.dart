import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/booking.dart';
import 'package:music_near_me/app/domain/repository/booking_repository.dart';

class GetHostBookingsUseCase {
  late final BookingRepository _bookingRepository;

  GetHostBookingsUseCase() {
    _bookingRepository = inject<BookingRepository>();
  }

  /// Get host bookings (bookings for host's listings) with pagination
  ///
  /// [page] The page number to fetch (starting from 1)
  /// [size] The number of bookings per page
  /// Returns [List<Booking>] containing host bookings
  /// Throws [NetworkException] if request fails
  Future<List<Booking>> execute({
    required int page,
    required int size,
  }) async {
    return await _bookingRepository.getHostBookings(
      page: page,
      size: size,
    );
  }
}
