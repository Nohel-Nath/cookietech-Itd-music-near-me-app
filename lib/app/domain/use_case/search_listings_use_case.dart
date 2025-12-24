
import 'package:music_near_me/app/data/datasource/remote/model/request/search_query_param.dart';
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/domain/model/listing_category.dart';
import 'package:music_near_me/app/domain/model/parking_type.dart';
import 'package:music_near_me/app/domain/model/space_type.dart';
import 'package:music_near_me/app/domain/repository/listing_repository.dart';
import 'package:music_near_me/app/domain/repository/profile_repository.dart';
  

/// Parameters for searching listings - View layer friendly structure
class SearchListingsParams {
  // Required fields
  final int page;
  final int size;
  final String sortBy;
  final String sortOrder;

  // Location fields
  final double? latitude;
  final double? longitude;
  final double? radiusKm;
  final String? city;
  final String? state;

  // Price fields
  final double? maxHourlyRate;
  final double? minHourlyRate;
  final double? maxDailyRate;

  // Filter fields
  final bool? is247Available;
  final List<SpaceType>? spaceTypes;
  final List<ParkingType>? parkingTypes;
  final List<String>? amenityNames;
  final String? startDatetime;
  final String? endDatetime;
  final ListingCategory? category;
  final String? excludeUserId;

  const SearchListingsParams({
    this.page = 1,
    this.size = 20,
    this.sortBy = SearchQueryParam.sortByCreatedAt,
    this.sortOrder = SearchQueryParam.sortOrderDesc,
    this.latitude,
    this.longitude,
    this.radiusKm,
    this.city,
    this.state,
    this.maxHourlyRate,
    this.minHourlyRate,
    this.maxDailyRate,
    this.is247Available,
    this.spaceTypes,
    this.parkingTypes,
    this.amenityNames,
    this.startDatetime,
    this.endDatetime,
    this.category,
    this.excludeUserId,
  });

  /// Convert to SearchQueryParam for repository layer
  SearchQueryParam toSearchQueryParam() {
    return SearchQueryParam(
      page: page,
      size: size,
      sortBy: sortBy,
      sortOrder: sortOrder,
      latitude: latitude,
      longitude: longitude,
      radiusKm: radiusKm,
      city: city,
      state: state,
      maxHourlyRate: maxHourlyRate,
      minHourlyRate: minHourlyRate,
      maxDailyRate: maxDailyRate,
      is247Available: is247Available,
      spaceTypes: spaceTypes?.map((e) => e.name).join(','),
      parkingTypes: parkingTypes?.map((e) => e.name).join(','),
      amenityNames: amenityNames?.join(','),
      startDatetime: startDatetime,
      endDatetime: endDatetime,
      category: category?.name,
      excludeUserId: excludeUserId,
    );
  }
}

/// Use case for searching listings with various filters
class SearchListingsUseCase {
  final ListingRepository _listingRepository;
  final ProfileRepository _profileRepository;

  SearchListingsUseCase(this._listingRepository,this._profileRepository);

  /// Execute the search listings use case
  ///
  /// Returns [List<Listing>] containing search results
  /// Throws [NetworkException] if request fails
  Future<List<Listing>> execute(SearchListingsParams params) async {
    final profile = await _profileRepository.getProfile();
    final searchQueryParam = params.toSearchQueryParam().copyWith(
      excludeUserId: profile.id,
      radiusKm: 500
    );
    return await _listingRepository.searchListings(searchQueryParam);
  }
}
