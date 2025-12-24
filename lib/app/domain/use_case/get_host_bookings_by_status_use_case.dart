
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/booking.dart';
import 'package:music_near_me/app/domain/repository/booking_repository.dart';

class GetHostBookingsByStatusUseCase {
  late final BookingRepository _bookingRepository;

  GetHostBookingsByStatusUseCase() {
    _bookingRepository = inject<BookingRepository>();
  }

  /// Get host bookings (bookings for host's listings) filtered by status with pagination
  ///
  /// [page] The page number to fetch (starting from 1)
  /// [size] The number of bookings per page
  /// [status] The booking status to filter by (e.g., 'confirmed', 'completed')
  /// Returns [List<Booking>] containing host bookings with the specified status
  /// Throws [NetworkException] if request fails
  Future<List<Booking>> execute({
    required int page,
    required int size,
    required String status,
  }) async {
    return await _bookingRepository.getHostBookingsByStatus(
      page: page,
      size: size,
      status: status,
    );
  }
}
