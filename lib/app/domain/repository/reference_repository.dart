import 'package:music_near_me/app/domain/model/amenity.dart';
import 'package:music_near_me/app/domain/model/listing_tag.dart';
import 'package:music_near_me/app/domain/model/accessibility_feature.dart';
import 'package:music_near_me/app/domain/model/vehicle_type.dart';

abstract class ReferenceRepository {
  /// Get list of available amenities
  ///
  /// Returns [List<Amenity>] containing amenities with id, name, and icon
  Future<List<Amenity>> getAmenities();

  /// Get list of available tags
  ///
  /// Returns [List<Tag>] containing tags with id and name
  Future<List<ListingTag>> getTags();

  /// Get list of available accessibility features
  ///
  /// Returns [List<AccessibilityFeature>] containing accessibility features with id and name
  Future<List<AccessibilityFeature>> getAccessibilityFeatures();

  /// Get list of available vehicle types
  ///
  /// Returns [List<VehicleType>] containing vehicle types with id, name, and category
  Future<List<VehicleType>> getVehicleTypes();
}
