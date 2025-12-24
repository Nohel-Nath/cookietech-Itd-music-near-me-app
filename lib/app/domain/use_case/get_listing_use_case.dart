import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/domain/repository/listing_repository.dart';

class GetListingUseCase{
  late final ListingRepository _listingRepository;

  GetListingUseCase(this._listingRepository);

  /// Executes the get listings flow and returns a list of [Listing] objects.
  ///
  /// Throws on failure.
  Future<Listing> execute(String listingId) async {
    return await _listingRepository.getListing(listingId);
  }
}