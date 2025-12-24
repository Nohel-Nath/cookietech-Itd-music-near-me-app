import 'package:music_near_me/app/data/datasource/remote/base_datasource_impl.dart';
import 'package:music_near_me/app/data/datasource/remote/end_points.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/create_or_update_listing_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/get_listings_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/search_query_param.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/create_listing_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/dashboard_stats_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/get_listings_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/host_profile_response.dart';



abstract class ListingRemoteDatasource {
  /// Create a new listing
  ///
  /// Returns [CreateListingResponse] containing listing data
  /// Throws [NetworkException] if request fails
  Future<CreateListingResponse> createListing(CreateOrUpdateListingRequest request);

  /// Create a new listing
  ///
  /// Returns [CreateListingResponse] containing listing data
  /// Throws [NetworkException] if request fails
  Future<ListingData> getListing(String listingId);

  /// Update an existing listing
  ///
  /// Returns [ListingData] containing updated listing data
  /// Throws [NetworkException] if request fails
  Future<ListingData> updateListing(String listingId, CreateOrUpdateListingRequest request);

  /// Get paginated list of listings
  ///
  /// Returns [GetListingsResponse] containing listings with pagination data
  /// Throws [NetworkException] if request fails
  Future<GetListingsResponse> getListings(GetListingsRequest request);

  /// Search listings with various filters
  ///
  /// Returns [GetListingsResponse] containing search results with pagination data
  /// Throws [NetworkException] if request fails
  Future<GetListingsResponse> searchListings(SearchQueryParam searchParams);

  /// Get listing host profile
  ///
  /// Returns [ProfileResponse] containing host profile data
  /// Throws [NetworkException] if request fails
  Future<HostProfileResponse> getListingHost(String listingId);

  /// Get host dashboard stats
  ///
  /// Returns [DashboardStatsResponse] containing dashboard statistics
  /// Throws [NetworkException] if request fails
  Future<DashboardStatsResponse> getHostDashboardStats();
}

class ListingRemoteDatasourceImpl extends BaseDatasourceImpl implements ListingRemoteDatasource {
  @override
  Future<CreateListingResponse> createListing(CreateOrUpdateListingRequest request) async {
    return await client.post<CreateListingResponse>(
      ApiRoutes.listings.create,
      data: request.toJson(),
      parser: (data) => CreateListingResponse.fromJson(data),
    );
  }

  @override
  Future<ListingData> updateListing(String listingId, CreateOrUpdateListingRequest request) async {
    return await client.put<ListingData>(
      ApiRoutes.listings.update(listingId),
      data: request.toJson(),
      parser: (data) => ListingData.fromJson(data),
    );
  }

  @override
  Future<GetListingsResponse> getListings(GetListingsRequest request) async {
    return await client.get<GetListingsResponse>(
      ApiRoutes.listings.myListings,
      queryParameters: request.toQueryParameters(),
      parser: (data) => GetListingsResponse.fromJson(data),
    );
  }

  @override
  Future<GetListingsResponse> searchListings(SearchQueryParam searchParams) async {
    return await client.get<GetListingsResponse>(
      ApiRoutes.listings.search,
      queryParameters: searchParams.toQueryParameters(),
      parser: (data) => GetListingsResponse.fromJson(data),
    );
  }

  @override
  Future<ListingData> getListing(String listingId) async{
    return await client.get<ListingData>(
      ApiRoutes.listings.get(listingId),
      parser: (data) => ListingData.fromJson(data),
    );
  }

  @override
  Future<HostProfileResponse> getListingHost(String listingId) async {
    return await client.get<HostProfileResponse>(
      ApiRoutes.listings.getHost(listingId),
      parser: (data) => HostProfileResponse.fromJson(data as Map<String, dynamic>),
    );
  }

  @override
  Future<DashboardStatsResponse> getHostDashboardStats() async {
    return await client.get<DashboardStatsResponse>(
      ApiRoutes.listings.hostDashboardStats,
      parser: (data) => DashboardStatsResponse.fromJson(data as Map<String, dynamic>),
    );
  }
}
