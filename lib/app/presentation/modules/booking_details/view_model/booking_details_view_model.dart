  
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/booking.dart';
import 'package:music_near_me/app/domain/model/host_profile.dart';
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/domain/use_case/get_booking_details_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_listing_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_booking_reviews_use_case.dart';
import 'package:music_near_me/app/domain/use_case/create_review_use_case.dart';
import 'package:music_near_me/app/domain/repository/listing_repository.dart';
import 'package:music_near_me/app/domain/model/booking_review.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/domain/model/created_review.dart';

class BookingDetailsViewModel extends ViewModel {
  final String _bookingId;

  late final GetBookingDetailsUseCase _getBookingDetailsUseCase =
      inject<GetBookingDetailsUseCase>();

  late final GetListingUseCase _getListingUseCase = inject<GetListingUseCase>();

  late final ListingRepository _listingRepository = inject<ListingRepository>();

  late final GetBookingReviewsUseCase _getBookingReviewsUseCase =
      inject<GetBookingReviewsUseCase>();

  late final CreateReviewUseCase _createReviewUseCase =
      inject<CreateReviewUseCase>();

  late final CommandState<Booking> getBookingDetailsCommand =
      createCommandState<Booking>(action: _getBookingDetails);

  late final CommandState<Listing> getListingDetailsCommand =
      createCommandState<Listing>(action: _getListingDetails);

  late final CommandState<HostProfile> getHostProfileCommand =
      createCommandState<HostProfile>(action: _getHostProfile);

  late final CommandState<BookingReviews> getBookingReviewsCommand =
      createCommandState<BookingReviews>(action: _getBookingReviews);

  late final CommandState<CreatedReview> createReviewCommand =
      createCommandState<CreatedReview>();

  String? _listingId;

  Future<Booking> _getBookingDetails() async {
    final booking = await _getBookingDetailsUseCase.execute(_bookingId);
    // Store the listing ID for later use
    _listingId = booking.listingId;

    // Automatically load listing details and host profile once we have the booking
    if (_listingId != null) {
      getListingDetailsCommand.execute();
      getHostProfileCommand.execute();
    }

    return booking;
  }

  Future<Listing> _getListingDetails() async {
    if (_listingId == null) throw Exception('Listing ID not available');
    return await _getListingUseCase.execute(_listingId!);
  }

  Future<HostProfile> _getHostProfile() async {
    if (_listingId == null) throw Exception('Listing ID not available');
    final hostProfileResponse = await _listingRepository.getListingHost(
      _listingId!,
    );
    return hostProfileResponse;
  }

  Future<BookingReviews> _getBookingReviews() async {
    // For driver viewing booking details, we want to see reviews from hosts
    return await _getBookingReviewsUseCase.execute(_bookingId, UserRole.host);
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

  BookingDetailsViewModel({required String bookingId}) : _bookingId = bookingId;
}
