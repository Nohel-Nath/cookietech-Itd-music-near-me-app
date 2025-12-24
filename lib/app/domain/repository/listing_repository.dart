import 'package:music_near_me/app/data/datasource/remote/model/request/create_or_update_listing_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/get_listings_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/search_query_param.dart';
import 'package:music_near_me/app/domain/model/host_profile.dart';
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/domain/model/dashboard_stats.dart';

abstract class ListingRepository {
  /// Create a new listing
  ///
  /// Returns [Listing] domain model
  /// Throws [NetworkException] if request fails
  Future<Listing> createListing(CreateOrUpdateListingRequest request);

  /// Create a new listing
  ///
  /// Returns [Listing] domain model
  /// Throws [NetworkException] if request fails
  Future<Listing> getListing(String listingId);

  /// Update an existing listing
  ///
  /// Returns [Listing] domain model
  /// Throws [NetworkException] if request fails
  Future<Listing> updateListing(
    String listingId,
    CreateOrUpdateListingRequest request,
  );

  /// Get paginated list of listings
  ///
  /// Returns [List<Listing>] domain models
  /// Throws [NetworkException] if request fails
  Future<List<Listing>> getListings(GetListingsRequest request);

  /// Search listings with various filters
  ///
  /// Returns [List<Listing>] domain models
  /// Throws [NetworkException] if request fails
  Future<List<Listing>> searchListings(SearchQueryParam searchParams);

  /// Get listing host profile
  ///
  /// Returns [Profile] domain model
  /// Throws [NetworkException] if request fails
  Future<HostProfile> getListingHost(String listingId);

  /// Get host dashboard stats
  ///
  /// Returns [DashboardStats] domain model
  /// Throws [NetworkException] if request fails
  Future<DashboardStats> getHostDashboardStats();
}
