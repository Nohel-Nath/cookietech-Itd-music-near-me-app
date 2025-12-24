
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/booking.dart';
import 'package:music_near_me/app/domain/repository/booking_repository.dart';



/// Use case for completing a booking
class CompleteBookingUseCase {
  late final BookingRepository _bookingRepository = inject<BookingRepository>();

  /// Execute the complete booking use case
  ///
  /// Returns [Booking] containing updated booking details
  /// Throws [NetworkException] if request fails
  Future<Booking> execute(String bookingId) async {
    return await _bookingRepository.completeBooking(bookingId);
  }
}
