import 'dart:io';


import 'package:music_near_me/app/data/datasource/remote/model/request/create_or_update_listing_request.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/domain/repository/file_upload_repository.dart';
import 'package:music_near_me/app/domain/repository/listing_repository.dart';


/// Result of create/update listing operation
class CreateOrUpdateListingResult {
  final Listing listing;
  final List<String>? uploadedImageUrls;

  const CreateOrUpdateListingResult({
    required this.listing,
    this.uploadedImageUrls,
  });
}

/// Exception thrown when listing images upload fails
class ListingImagesUploadException implements Exception {
  final String message;

  const ListingImagesUploadException(this.message);

  @override
  String toString() => 'ListingImagesUploadException: $message';
}

/// Exception thrown when listing creation/update fails
class ListingCreationException implements Exception {
  final String message;
  final List<String>? uploadedImageUrls; // Preserve uploaded URLs for retry

  const ListingCreationException(this.message, {this.uploadedImageUrls});

  @override
  String toString() => 'ListingCreationException: $message';
}

class CreateListingParams {
  final String title;
  final String description;
  final List<File> images;
  final String addressLine1;
  final String addressLine2;
  final String city;
  final String state;
  final String postalCode;
  final String country;
  final double latitude;
  final double longitude;
  final String spaceType;
  final int totalSpaces;
  final String parkingType;
  final double hourlyRate;
  final double dailyRate;
  final double weeklyRate;
  final double monthlyRate;
  final String? defaultAvailabilityStartTime;
  final String? defaultAvailabilityEndTime;
  final bool is247Available;
  final List<String> amenityIds;
  final List<String> tagIds;
  final List<String> accessibilityFeatureIds;
  final List<String> vehicleTypeIds;
  final List<String>? cachedImageUrls; // Pre-populated image URLs from existing listing

  const CreateListingParams({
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
    required this.amenityIds,
    required this.tagIds,
    required this.accessibilityFeatureIds,
    required this.vehicleTypeIds,
    this.cachedImageUrls,
  });

  CreateListingParams copyWith({
    String? title,
    String? description,
    List<File>? images,
    String? addressLine1,
    String? addressLine2,
    String? city,
    String? state,
    String? postalCode,
    String? country,
    double? latitude,
    double? longitude,
    String? spaceType,
    int? totalSpaces,
    String? parkingType,
    double? hourlyRate,
    double? dailyRate,
    double? weeklyRate,
    double? monthlyRate,
    String? defaultAvailabilityStartTime,
    String? defaultAvailabilityEndTime,
    bool? is247Available,
    List<String>? amenityIds,
    List<String>? tagIds,
    List<String>? accessibilityFeatureIds,
    List<String>? vehicleTypeIds,
    List<String>? cachedImageUrls,
  }) {
    return CreateListingParams(
      title: title ?? this.title,
      description: description ?? this.description,
      images: images ?? this.images,
      addressLine1: addressLine1 ?? this.addressLine1,
      addressLine2: addressLine2 ?? this.addressLine2,
      city: city ?? this.city,
      state: state ?? this.state,
      postalCode: postalCode ?? this.postalCode,
      country: country ?? this.country,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      spaceType: spaceType ?? this.spaceType,
      totalSpaces: totalSpaces ?? this.totalSpaces,
      parkingType: parkingType ?? this.parkingType,
      hourlyRate: hourlyRate ?? this.hourlyRate,
      dailyRate: dailyRate ?? this.dailyRate,
      weeklyRate: weeklyRate ?? this.weeklyRate,
      monthlyRate: monthlyRate ?? this.monthlyRate,
      defaultAvailabilityStartTime: defaultAvailabilityStartTime ?? this.defaultAvailabilityStartTime,
      defaultAvailabilityEndTime: defaultAvailabilityEndTime ?? this.defaultAvailabilityEndTime,
      is247Available: is247Available ?? this.is247Available,
      amenityIds: amenityIds ?? this.amenityIds,
      tagIds: tagIds ?? this.tagIds,
      accessibilityFeatureIds: accessibilityFeatureIds ?? this.accessibilityFeatureIds,
      vehicleTypeIds: vehicleTypeIds ?? this.vehicleTypeIds,
      cachedImageUrls: cachedImageUrls ?? this.cachedImageUrls,
    );
  }
}

/// Use case for handling create/update listing flow.
class CreateOrUpdateListingUseCase {
  late final ListingRepository _listingRepository = inject<ListingRepository>();
  late final FileUploadRepository _fileUploadRepository = inject<FileUploadRepository>();

  /// Executes the create or update listing flow and returns the [Listing] response.
  ///
  /// [isUpdate] - Set to true for update operation, false for create operation
  /// [listingId] - Required when [isUpdate] is true, ignored when [isUpdate] is false
  ///
  /// Throws on failure.
  Future<CreateOrUpdateListingResult> execute(
    CreateListingParams params, {
    bool isUpdate = false,
    String? listingId,
  }) async {
    List<String> imageUrls = [];

    // Handle image URLs based on our implementation
    if (params.cachedImageUrls != null && params.cachedImageUrls!.isNotEmpty) {
      // Use pre-populated URLs from existing listing (no need to re-upload)
      imageUrls = params.cachedImageUrls!;
    }
    
    // Add any new images that need to be uploaded
    if (params.images.isNotEmpty) {
      try {
        final newImageUrls = await _fileUploadRepository.uploadImages(params.images);
        imageUrls.addAll(newImageUrls);
      } catch (e) {
        // Re-throw upload error so caller can handle it
        throw ListingImagesUploadException('Failed to upload listing images: $e');
      }
    }

    try {
      final request = CreateOrUpdateListingRequest(
        title: params.title,
        description: params.description,
        images: imageUrls,
        addressLine1: params.addressLine1,
        addressLine2: params.addressLine2,
        city: params.city,
        state: params.state,
        postalCode: params.postalCode,
        country: params.country,
        latitude: params.latitude,
        longitude: params.longitude,
        spaceType: params.spaceType,
        totalSpaces: params.totalSpaces,
        parkingType: params.parkingType,
        hourlyRate: params.hourlyRate,
        dailyRate: params.dailyRate,
        weeklyRate: params.weeklyRate,
        monthlyRate: params.monthlyRate,
        defaultAvailabilityStartTime: params.defaultAvailabilityStartTime,
        defaultAvailabilityEndTime: params.defaultAvailabilityEndTime,
        is247Available: params.is247Available,
        amenityIds: params.amenityIds,
        tagIds: params.tagIds,
        accessibilityFeatureIds: params.accessibilityFeatureIds,
        vehicleTypeIds: params.vehicleTypeIds,
      );

      Listing listing;
      if (isUpdate) {
        if (listingId == null) {
          throw ArgumentError('listingId is required when isUpdate is true');
        }
        listing = await _listingRepository.updateListing(listingId, request);
      } else {
        listing = await _listingRepository.createListing(request);
      }

      return CreateOrUpdateListingResult(
        listing: listing,
        uploadedImageUrls: imageUrls.isNotEmpty ? imageUrls : null,
      );
    } catch (e) {
      // If listing creation/update fails but images were uploaded, return the uploaded URLs
      // so they can be cached for retry
      final operation = isUpdate ? 'update' : 'create';
      throw ListingCreationException(
        'Failed to $operation listing: $e',
        uploadedImageUrls: imageUrls.isNotEmpty ? imageUrls : null,
      );
    }
  }
} 