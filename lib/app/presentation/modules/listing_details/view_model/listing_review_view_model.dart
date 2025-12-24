
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/result/result.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/listings_reviews.dart';
import 'package:music_near_me/app/domain/use_case/get_listing_reviews_use_case.dart';

class ListingReviewViewModel extends ViewModel {
  late final GetListingReviewsUseCase _getListingReviewsUseCase =
      inject<GetListingReviewsUseCase>();

  // Command state for loading reviews
  late final CommandState<ListingsReviews> loadReviewsCommand =
      createCommandState<ListingsReviews>();

  // Getters

  ListingsReviews? get listingsReviews => loadReviewsCommand.value;

  // Convenience getters for specific data
  List<ReviewSummary> get recentReviews => listingsReviews?.recentReviews ?? [];

  int get totalReviews => listingsReviews?.totalReviews ?? 0;

  double get averageRating => listingsReviews?.averageRating ?? 0.0;

  Map<String, int> get ratingDistribution =>
      listingsReviews?.ratingDistribution ?? {};

  /// Internal method to load reviews
  Future<Result<ListingsReviews>?> loadReviews({
    required String listingId,
    ErrorCallback? onError,
    LoadingCallback? onLoading,
    void Function()? onSuccess,
  }) async {
    final params = GetListingReviewsParams(
      listingId: listingId,
      reviewType: 'renter_to_host',
    );

    return loadReviewsCommand.executeExact(
      action: () {
        return _getListingReviewsUseCase.execute(params);
      },
      onError: onError,
      onLoading: onLoading,
      onSuccess: (_) => onSuccess?.call(),
    );
  }
}
