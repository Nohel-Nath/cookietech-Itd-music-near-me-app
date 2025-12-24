  
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/booking.dart';
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/domain/use_case/get_booking_details_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_listing_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_user_details_use_case.dart';
import 'package:music_near_me/app/domain/use_case/complete_booking_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_booking_reviews_use_case.dart';
import 'package:music_near_me/app/domain/use_case/create_review_use_case.dart';
import 'package:music_near_me/app/domain/model/booking_review.dart';
import 'package:music_near_me/app/domain/model/created_review.dart';


class ReservationDetailsViewModel extends ViewModel {
  final String _bookingId;

  late final GetBookingDetailsUseCase _getBookingDetailsUseCase =
      inject<GetBookingDetailsUseCase>();

  late final GetUserDetailsUseCase _getUserDetailsUseCase =
      inject<GetUserDetailsUseCase>();

  late final GetListingUseCase _getListingUseCase = inject<GetListingUseCase>();

  late final CompleteBookingUseCase _completeBookingUseCase =
      inject<CompleteBookingUseCase>();

  late final GetBookingReviewsUseCase _getBookingReviewsUseCase =
      inject<GetBookingReviewsUseCase>();

  late final CreateReviewUseCase _createReviewUseCase =
      inject<CreateReviewUseCase>();

  late final CommandState<Booking> getBookingDetailsCommand =
      createCommandState<Booking>(action: _getBookingDetails);

  late final CommandState<Profile> getRenterDetailsCommand =
      createCommandState<Profile>(action: _getRenterDetails);

  late final CommandState<Listing> getListingDetailsCommand =
      createCommandState<Listing>(action: _getListingDetails);

  late final CommandState<Booking> completeBookingCommand =
      createCommandState<Booking>(action: _completeBookingAction);

  late final CommandState<BookingReviews> getBookingReviewsCommand =
      createCommandState<BookingReviews>(action: _getBookingReviews);

  late final CommandState<CreatedReview> createReviewCommand =
      createCommandState<CreatedReview>();

  String? _renterId;
  String? _listingId;

  Future<Booking> _getBookingDetails() async {
    final booking = await _getBookingDetailsUseCase.execute(_bookingId);
    // Store the renter ID and listing ID for later use
    _renterId = booking.renterId;
    _listingId = booking.listingId;

    // Automatically load renter details and listing details once we have the booking
    if (_renterId != null) {
      getRenterDetailsCommand.execute();
    }
    if (_listingId != null) {
      getListingDetailsCommand.execute();
    }

    // Load reviews if booking is complete

    return booking;
  }

  Future<Profile> _getRenterDetails() async {
    if (_renterId == null) throw Exception('Renter ID not available');
    return await _getUserDetailsUseCase.execute(_renterId!);
  }

  Future<Listing> _getListingDetails() async {
    if (_listingId == null) throw Exception('Listing ID not available');
    return await _getListingUseCase.execute(_listingId!);
  }

  Future<Booking> _completeBookingAction() async {
    await _completeBookingUseCase.execute(_bookingId);

    // Refresh booking details to get the updated booking
    final updatedBooking = await _getBookingDetailsUseCase.execute(_bookingId);

    // Return the updated booking details
    return updatedBooking;
  }

  Future<BookingReviews> _getBookingReviews() async {
    // For host viewing reservation details, we want to see reviews from drivers
    return await _getBookingReviewsUseCase.execute(_bookingId, UserRole.driver);
  }

  Future<CreatedReview> createReview({
    required int rating,
    required String reviewText,
  }) async {
    final params = CreateReviewParams(
      bookingId: _bookingId,
      rating: rating,
      reviewText: reviewText,
    );

    final result = await _createReviewUseCase.execute(params);

    // Refresh booking reviews after creating a review
    getBookingReviewsCommand.execute();

    return result;
  }

  ReservationDetailsViewModel({required String bookingId})
    : _bookingId = bookingId;
}
