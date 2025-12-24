  
import 'package:music_near_me/app/data/datasource/remote/model/response/get_listings_response.dart';
import 'package:music_near_me/app/data/mappers/listing_response_mapper.dart';
import 'package:music_near_me/app/domain/model/listing.dart';





class PaginatedListings {
  final List<Listing> listings;
  final int total;
  final int page;
  final int size;
  final bool hasNext;
  final bool hasPrev;

  const PaginatedListings({
    required this.listings,
    required this.total,
    required this.page,
    required this.size,
    required this.hasNext,
    required this.hasPrev,
  });
}

extension GetListingsResponseMapper on GetListingsResponse {
  PaginatedListings toDomain() {
    return PaginatedListings(
      listings: listings.map((listingData) => listingData.toDomain()).toList(),
      total: total,
      page: page,
      size: size,
      hasNext: hasNext,
      hasPrev: hasPrev,
    );
  }
}
