import 'package:music_near_me/app/data/datasource/remote/listing_remote_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/create_or_update_listing_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/get_listings_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/search_query_param.dart';
import 'package:music_near_me/app/data/mappers/get_listings_response_mapper.dart';
import 'package:music_near_me/app/data/mappers/host_profile_response_mapper.dart';
import 'package:music_near_me/app/data/mappers/dashboard_stats_response_mapper.dart';
import 'package:music_near_me/app/domain/model/dashboard_stats.dart';
import 'package:music_near_me/app/data/mappers/listing_response_mapper.dart';
import 'package:music_near_me/app/domain/model/host_profile.dart';
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/domain/repository/listing_repository.dart';

class ListingRepositoryImpl implements ListingRepository {
  final ListingRemoteDatasource _remoteDatasource;

  ListingRepositoryImpl(this._remoteDatasource);

  @override
  Future<Listing> createListing(CreateOrUpdateListingRequest request) async {
    final response = await _remoteDatasource.createListing(request);
    return response.toDomain();
  }

  @override
  Future<Listing> updateListing(String listingId, CreateOrUpdateListingRequest request) async {
    final response = await _remoteDatasource.updateListing(listingId, request);
    return response.toDomain();
  }

  @override
  Future<List<Listing>> getListings(GetListingsRequest request) async {
    final response = await _remoteDatasource.getListings(request);
    return response.toDomain().listings;
  }

  @override
  Future<List<Listing>> searchListings(SearchQueryParam searchParams) async {
    final response = await _remoteDatasource.searchListings(searchParams);
    return response.toDomain().listings;
  }

  @override
  Future<Listing> getListing(String listingId) async{
    final response = await _remoteDatasource.getListing(listingId);
    return response.toDomain();
  }

  @override
  Future<HostProfile> getListingHost(String listingId) async {
    final response = await _remoteDatasource.getListingHost(listingId);
    return response.toHostProfile();
  }

  @override
  Future<DashboardStats> getHostDashboardStats() async {
    final response = await _remoteDatasource.getHostDashboardStats();
    return response.toDashboardStats();
  }
}
