
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/booking_review.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/domain/repository/booking_repository.dart';



class GetBookingReviewsUseCase {
  late final BookingRepository _bookingRepository;

  GetBookingReviewsUseCase() {
    _bookingRepository = inject<BookingRepository>();
  }

  /// Get booking reviews by booking ID and user role
  ///
  /// [bookingId] The ID of the booking to fetch reviews for
  /// [userRole] The role of the user requesting reviews (driver or host)
  /// Returns [BookingReviews] containing reviews, metadata, and review permissions
  /// Throws [NetworkException] if request fails
  Future<BookingReviews> execute(String bookingId, UserRole userRole) async {
    return await _bookingRepository.getBookingReviews(bookingId, userRole);
  }
}
