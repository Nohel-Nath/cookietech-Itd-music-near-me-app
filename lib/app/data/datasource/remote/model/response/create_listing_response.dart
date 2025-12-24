import 'package:music_near_me/app/data/datasource/remote/model/response/accessibility_features_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/amenities_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/tags_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/vehicle_types_response.dart';

  

class CreateListingResponse {
  final bool success;
  final String message;
  final ListingData listing;

  const CreateListingResponse({
    required this.success,
    required this.message,
    required this.listing,
  });

  factory CreateListingResponse.fromJson(dynamic json) {
    return CreateListingResponse(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      listing: ListingData.fromJson(json['listing']),
    );
  }
}

class ListingData {
  final String title;
  final String description;
  final List<String> images;
  final String addressLine1;
  final String addressLine2;
  final String city;
  final String state;
  final String postalCode;
  final String country;
  final String latitude;
  final String longitude;
  final String spaceType;
  final int totalSpaces;
  final String parkingType;
  final String hourlyRate;
  final String dailyRate;
  final String weeklyRate;
  final String monthlyRate;
  final String defaultAvailabilityStartTime;
  final String defaultAvailabilityEndTime;
  final bool is247Available;
  final String id;
  final String hostId;
  final String createdAt;
  final String updatedAt;
  final double rating;
  final int reviewCount;
  final AmenitiesResponse amenities;
  final TagsResponse tags;
  final AccessibilityFeaturesResponse accessibilityFeatures;
  final VehicleTypesResponse vehicleTypes;
  final String status;

  const ListingData({
    required this.title,
    required this.description,
    required this.images,
    required this.addressLine1,
    required this.addressLine2,
    required this.city,
    required this.state,
    required this.postalCode,
    required this.country,
    required this.latitude,
    required this.longitude,
    required this.spaceType,
    required this.totalSpaces,
    required this.parkingType,
    required this.hourlyRate,
    required this.dailyRate,
    required this.weeklyRate,
    required this.monthlyRate,
    required this.defaultAvailabilityStartTime,
    required this.defaultAvailabilityEndTime,
    required this.is247Available,
    required this.id,
    required this.hostId,
    required this.createdAt,
    required this.updatedAt,
    required this.rating,
    required this.reviewCount,
    required this.amenities,
    required this.tags,
    required this.accessibilityFeatures,
    required this.vehicleTypes,
    required this.status,
  });

  factory ListingData.fromJson(dynamic json) {
    return ListingData(
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      images: (json['images'] as List<dynamic>?)?.map((image) => image.toString()).toList() ?? [],
      addressLine1: json['address_line_1'] as String? ?? '',
      addressLine2: json['address_line_2'] as String? ?? '',
      city: json['city'] as String? ?? '',
      state: json['state'] as String? ?? '',
      postalCode: json['postal_code'] as String? ?? '',
      country: json['country'] as String? ?? '',
      latitude: json['latitude'] as String? ?? '',
      longitude: json['longitude'] as String? ?? '',
      spaceType: json['space_type'] as String? ?? '',
      totalSpaces: json['total_spaces'] as int? ?? 0,
      parkingType: json['parking_type'] as String? ?? '',
      hourlyRate: json['hourly_rate'] as String? ?? '',
      dailyRate: json['daily_rate'] as String? ?? '',
      weeklyRate: json['weekly_rate'] as String? ?? '',
      monthlyRate: json['monthly_rate'] as String? ?? '',
      defaultAvailabilityStartTime: json['default_availability_start_time'] as String? ?? '',
      defaultAvailabilityEndTime: json['default_availability_end_time'] as String? ?? '',
      is247Available: json['is_24_7_available'] as bool? ?? false,
      id: json['id'] as String? ?? '',
      hostId: json['host_id'] as String? ?? '',
      createdAt: json['created_at'] as String? ?? '',
      updatedAt: json['updated_at'] as String? ?? '',
      rating: (json['average_rating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: json['total_reviews'] as int? ?? 0,
      amenities: AmenitiesResponse.fromJson(json['amenities'] ?? []),
      tags: TagsResponse.fromJson(json['tags'] ?? []),
      accessibilityFeatures: AccessibilityFeaturesResponse.fromJson(json['accessibility_features'] ?? []),
      vehicleTypes: VehicleTypesResponse.fromJson(json['vehicle_types'] ?? []),
      status: json['status'] as String? ?? 'active',
    );
  }
}
