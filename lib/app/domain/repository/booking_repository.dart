import 'package:music_near_me/app/domain/model/booking.dart';
import 'package:music_near_me/app/domain/model/booking_data.dart';
import 'package:music_near_me/app/domain/model/booking_create_result.dart';
import 'package:music_near_me/app/domain/model/booking_review.dart';
import 'package:music_near_me/app/domain/model/profile.dart';

abstract class BookingRepository {
  /// Create a new booking
  ///
  /// Returns [BookingCreateResult] containing booking details and creation status
  /// Throws [NetworkException] if request fails
  Future<BookingCreateResult> createBooking(BookingData bookingData);

  Future<List<Booking>> getMyBookings({
    required int page,
    required int size,
    required BookingStatus status,
  });

  /// Get host bookings (bookings for host's listings)
  ///
  /// Returns [List<Booking>] containing paginated host bookings
  /// Throws [NetworkException] if request fails
  Future<List<Booking>> getHostBookings({required int page, required int size});

  /// Get host bookings with status filter (bookings for host's listings)
  ///
  /// Returns [List<Booking>] containing paginated host bookings filtered by status
  /// Throws [NetworkException] if request fails
  Future<List<Booking>> getHostBookingsByStatus({
    required int page,
    required int size,
    required String status,
  });

  /// Get today's bookings
  ///
  /// Returns [List<Booking>] containing today's bookings
  /// Throws [NetworkException] if request fails
  Future<List<Booking>> getTodayBookings({
    required int page,
    required int size,
  });

  /// Get booking details
  ///
  /// Returns [Booking] containing booking details
  /// Throws [NetworkException] if request fails
  Future<Booking> getBookingDetails(String bookingId);

  /// Download booking invoice
  ///
  /// Returns [List<int>] containing PDF bytes
  /// Throws [NetworkException] if request fails
  Future<List<int>> downloadInvoice(String bookingId);

  /// Complete a booking
  ///
  /// Returns [Booking] containing updated booking details
  /// Throws [NetworkException] if request fails
  Future<Booking> completeBooking(String bookingId);

  /// Get booking reviews
  ///
  /// Returns [BookingReviews] containing booking reviews and metadata
  /// Throws [NetworkException] if request fails
  Future<BookingReviews> getBookingReviews(String bookingId, UserRole userRole);
}
