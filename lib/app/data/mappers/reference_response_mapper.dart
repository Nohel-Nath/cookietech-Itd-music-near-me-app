
import 'package:music_near_me/app/data/datasource/remote/model/response/amenities_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/tags_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/accessibility_features_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/vehicle_types_response.dart';
import 'package:music_near_me/app/domain/model/amenity.dart';
import 'package:music_near_me/app/domain/model/amenity_icon.dart';
import 'package:music_near_me/app/domain/model/listing_tag.dart';
import 'package:music_near_me/app/domain/model/accessibility_feature.dart';
import 'package:music_near_me/app/domain/model/accessibility_feature_icon.dart';
import 'package:music_near_me/app/domain/model/vehicle_type.dart';
  


/// Mapper extensions for Reference response models

extension AmenityResponseMapper on AmenityResponse {
  /// Maps [AmenityResponse] (DTO) to the Domain [Amenity] entity.
  /// Returns null if the icon doesn't exist in [AmenityIcon] enum.
  Amenity? toDomain() {
    // Find matching AmenityIcon by icon string
    final amenityIcon = AmenityIcon.values.where((e) => e.icon == icon).firstOrNull;
    
    // Only map if we have a matching icon in our enum
    if (amenityIcon != null) {
      return Amenity(
        id: id,
        name: name,
        icon: amenityIcon,
      );
    }
    
    // Return null if no matching icon found
    return null;
  }
}

extension AmenitiesResponseMapper on AmenitiesResponse {
  /// Maps [AmenitiesResponse] to List<Amenity>
  /// Filters out amenities that don't have matching icons in [AmenityIcon] enum
  List<Amenity> toDomain() {
    return amenities
        .map((amenity) => amenity.toDomain())
        .where((amenity) => amenity != null)
        .cast<Amenity>()
        .toList();
  }
}

extension TagResponseMapper on TagResponse {
  /// Maps [TagResponse] (DTO) to the Domain [ListingTag] entity.
  ListingTag toDomain() {
    return ListingTag(
      id: id,
      name: name,
    );
  }
}

extension TagsResponseMapper on TagsResponse {
  /// Maps [TagsResponse] to List<Tag>
  List<ListingTag> toDomain() {
    return tags.map((tag) => tag.toDomain()).toList();
  }
}

extension AccessibilityFeatureResponseMapper on AccessibilityFeatureResponse {
  /// Maps [AccessibilityFeatureResponse] (DTO) to the Domain [AccessibilityFeature] entity.
  /// Returns null if the icon doesn't exist in [AccessibilityFeatureIcon] enum.
  AccessibilityFeature? toDomain() {
    // Find matching AccessibilityFeatureIcon by icon string
    final accessibilityIcon = AccessibilityFeatureIcon.values.where((e) => e.icon == icon).firstOrNull;
    
    // Only map if we have a matching icon in our enum
    if (accessibilityIcon != null) {
      return AccessibilityFeature(
        id: id,
        name: name,
        icon: accessibilityIcon,
      );
    }
    
    // Return null if no matching icon found
    return null;
  }
}

extension AccessibilityFeaturesResponseMapper on AccessibilityFeaturesResponse {
  /// Maps [AccessibilityFeaturesResponse] to List<AccessibilityFeature>
  /// Filters out accessibility features that don't have matching icons in [AccessibilityFeatureIcon] enum
  List<AccessibilityFeature> toDomain() {
    return accessibilityFeatures
        .map((feature) => feature.toDomain())
        .where((feature) => feature != null)
        .cast<AccessibilityFeature>()
        .toList();
  }
}

extension VehicleTypeResponseMapper on VehicleTypeResponse {
  /// Maps [VehicleTypeResponse] (DTO) to the Domain [VehicleType] entity.
  VehicleType toDomain() {
    return VehicleType(
      id: id,
      name: name,
      category: VehicleCategory.fromString(category),
    );
  }
}

extension VehicleTypesResponseMapper on VehicleTypesResponse {
  /// Maps [VehicleTypesResponse] to List<VehicleType>
  List<VehicleType> toDomain() {
    return vehicleTypes.map((vehicleType) => vehicleType.toDomain()).toList();
  }
}
