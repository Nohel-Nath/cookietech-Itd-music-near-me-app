
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/booking.dart';
import 'package:music_near_me/app/domain/repository/booking_repository.dart';


class GetTodayBookingsUseCase {
  late final BookingRepository _bookingRepository;

  GetTodayBookingsUseCase() {
    _bookingRepository = inject<BookingRepository>();
  }

  /// Get today's bookings
  ///
  /// Returns [List<Booking>] containing today's bookings
  /// Throws [NetworkException] if request fails
  Future<List<Booking>> execute({int page = 1, int size = 20}) async {
    return await _bookingRepository.getTodayBookings(page: page, size: size);
  }
}
