import 'dart:io';

import 'package:flutter/material.dart';

import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/entities/place_entity.dart';
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/domain/model/listing_availability.dart';
import 'package:music_near_me/app/domain/model/listing_space.dart';
import 'package:music_near_me/app/domain/model/parking_type.dart';
import 'package:music_near_me/app/domain/use_case/create_or_update_use_case.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/model/add_parking_ui_model.dart';

class AddParkingViewModel extends ViewModel {
  AddParkingUiModel _addParking = const AddParkingUiModel();
  String? _editingListingId; // Store the ID of the listing being edited

  AddParkingUiModel get addParking => _addParking;
  String? get editingListingId => _editingListingId;

  late final CreateOrUpdateListingUseCase _createOrUpdateListingUseCase = inject<CreateOrUpdateListingUseCase>();

  late final CommandState<Listing> createListingCommand = createCommandState<Listing>(
    action: _createOrUpdateListing,
  );

  // Cache pre-populated image URLs from existing listings (for edit mode)
  List<String>? _cachedImageUrls; // Cache pre-populated image URLs from existing listings (for edit mode)

  void setParkingType(ParkingType type) {
    _addParking = _addParking.copyWith(parkingType: type);
  }

  // Set the listing ID when editing an existing listing
  void setEditingListingId(String listingId) {
    _editingListingId = listingId;
  }

  // Convenience setters used by step VMs/widgets
  void setLocation(PlaceEntity place) {
    _addParking = _addParking.copyWith(parkingLocation: place);
  }

  void setTitle(String? title) {
    _addParking = _addParking.copyWith(title: title);
  }

  void setDescription(String? description) {
    _addParking = _addParking.copyWith(description: description);
  }

  void setAmenities(List<String> amenities) {
    _addParking = _addParking.copyWith(amenities: amenities);
  }

  void setAccessibilityFeatures(List<String> accessibilityFeatures) {
    _addParking = _addParking.copyWith(accessibilityFeatures: accessibilityFeatures);
  }

  void setListingSpace(ListingSpace listingSpace) {
    _addParking = _addParking.copyWith(listingSpace: listingSpace);
  }

  void setImages(List<File> images) {
    _addParking = _addParking.copyWith(images: images);
  }

  // Set images with both File images and pre-populated URLs
  void setImagesWithUrls(List<File> images, List<String> prePopulatedUrls) {
    _addParking = _addParking.copyWith(images: images);
    _cachedImageUrls = prePopulatedUrls;
  }

  void setTags(List<String> tags) {
    _addParking = _addParking.copyWith(tags: tags);
  }

  void setAvailability(ListingAvailability availability) {
    _addParking = _addParking.copyWith(availability: availability);
  }

  Future<Listing> _createOrUpdateListing() async {
    try {
      final result = await _createOrUpdateListingUseCase.execute(
        CreateListingParams(
          title: _addParking.title ?? '',
          description: _addParking.description ?? '',
          images: _addParking.images,
          addressLine1: _addParking.parkingLocation?.addressLine1 ?? '',
          addressLine2: _addParking.parkingLocation?.addressLine2 ?? '',
          city: _addParking.parkingLocation?.city ?? '',
          state: _addParking.parkingLocation?.state ?? '',
          postalCode: _addParking.parkingLocation?.postalCode ?? '',
          country: _addParking.parkingLocation?.country ?? 'US',
          latitude: _addParking.parkingLocation?.lat ?? 0.0,
          longitude: _addParking.parkingLocation?.lng ?? 0.0,
          spaceType: _addParking.listingSpace?.spaceType.value ?? 'STANDARD',
          totalSpaces: _addParking.listingSpace?.capacity ?? 1,
          parkingType: _addParking.parkingType?.name.toUpperCase() ?? 'UNCOVERED',
          hourlyRate: _addParking.listingSpace?.hourlyPrice ?? 0.0,
          dailyRate: _addParking.listingSpace?.dailyPrice ?? 0.0,
          weeklyRate: _addParking.listingSpace?.weeklyPrice ?? 0.0,
          monthlyRate: _addParking.listingSpace?.monthlyPrice ?? 0.0,
          defaultAvailabilityStartTime: _timeOfDayToString(_addParking.availability?.startTime) ?? '06:00:00',
          defaultAvailabilityEndTime: _timeOfDayToString(_addParking.availability?.endTime) ?? '22:00:00',
          is247Available: _addParking.availability?.is247Available ?? false,
          amenityIds: _addParking.amenities,
          tagIds: _addParking.tags,
          accessibilityFeatureIds: _addParking.accessibilityFeatures, // Not captured in current flow
          vehicleTypeIds: _addParking.listingSpace?.vehicleTypes ?? [],
          cachedImageUrls: _cachedImageUrls,
        ),
        isUpdate: _editingListingId != null,
        listingId: _editingListingId,
      );
      return result.listing;
    } catch (e) {
      // Re-throw the error
      rethrow;
    }
  }

  /// Helper method to convert TimeOfDay to 24-hour format string
  String? _timeOfDayToString(TimeOfDay? time) {
    if (time == null) return null;
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute:00';
  }
}
