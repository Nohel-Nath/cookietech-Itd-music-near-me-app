
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/booking.dart';
import 'package:music_near_me/app/domain/repository/booking_repository.dart';



class GetBookingDetailsUseCase {
  late final BookingRepository _bookingRepository;

  GetBookingDetailsUseCase() {
    _bookingRepository = inject<BookingRepository>();
  }

  /// Get booking details by booking ID
  ///
  /// [bookingId] The ID of the booking to fetch details for
  /// Returns [Booking] containing detailed booking information
  /// Throws [NetworkException] if request fails
  Future<Booking> execute(String bookingId) async {
    return await _bookingRepository.getBookingDetails(bookingId);
  }
}
