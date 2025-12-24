import 'package:music_near_me/app/domain/model/booking.dart';
import 'package:music_near_me/app/domain/repository/booking_repository.dart';


/// Parameters required to fetch user's bookings.
class GetMyBookingsParams {
  final int page;
  final int size;
  final BookingStatus status;

  const GetMyBookingsParams({
    this.page = 1,
    this.size = 20,
    required this.status,
  });
}

/// Use case for fetching user's bookings with pagination and status filtering.
class GetMyBookingsUseCase {
  late final BookingRepository _bookingRepository;

  GetMyBookingsUseCase(this._bookingRepository);

  /// Executes the get my bookings flow and returns a list of [Booking] objects.
  ///
  /// Throws on failure.
  Future<List<Booking>> execute(GetMyBookingsParams params) async {
    return await _bookingRepository.getMyBookings(
      page: params.page,
      size: params.size,
      status: params.status,
    );
  }
}