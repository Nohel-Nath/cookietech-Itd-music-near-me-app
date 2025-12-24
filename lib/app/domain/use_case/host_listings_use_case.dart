
import 'package:music_near_me/app/data/datasource/remote/model/request/get_listings_request.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/domain/repository/listing_repository.dart';

/// Parameters required to fetch host listings.
class HostListingsParams {
  final int page;
  final int size;

  const HostListingsParams({
    this.page = 1,
    this.size = 20,
  });
}

/// Use case for fetching host listings with pagination.
class HostListingsUseCase {
  late final ListingRepository _listingRepository = inject<ListingRepository>();

  HostListingsUseCase();

  /// Executes the get listings flow and returns a list of [Listing] objects.
  ///
  /// Throws on failure.
  Future<List<Listing>> execute(HostListingsParams params) async {
    final request = GetListingsRequest(
      page: params.page,
      size: params.size,
    );
    
    return await _listingRepository.getListings(request);
  }
}
