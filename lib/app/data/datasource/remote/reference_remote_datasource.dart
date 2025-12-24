import 'package:music_near_me/app/data/datasource/remote/base_datasource_impl.dart';
import 'package:music_near_me/app/data/datasource/remote/end_points.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/accessibility_features_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/amenities_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/tags_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/vehicle_types_response.dart';

abstract class ReferenceRemoteDataSource {
  /// Get list of available amenities
  /// 
  /// Returns [AmenitiesResponse] containing list of amenities with id, name, and icon
  /// Throws [NetworkException] if request fails
  Future<AmenitiesResponse> getAmenities();

  /// Get list of available tags
  /// 
  /// Returns [TagsResponse] containing list of tags with id and name
  /// Throws [NetworkException] if request fails
  Future<TagsResponse> getTags();

  /// Get list of available accessibility features
  /// 
  /// Returns [AccessibilityFeaturesResponse] containing list of accessibility features with id and name
  /// Throws [NetworkException] if request fails
  Future<AccessibilityFeaturesResponse> getAccessibilityFeatures();

  /// Get list of available vehicle types
  /// 
  /// Returns [VehicleTypesResponse] containing list of vehicle types with id, name, and category
  /// Throws [NetworkException] if request fails
  Future<VehicleTypesResponse> getVehicleTypes();
}

class ReferenceRemoteDataSourceImpl extends BaseDatasourceImpl
    implements ReferenceRemoteDataSource {
  final ReferenceApi route = ApiRoutes.referenceApi;

  @override
  Future<AmenitiesResponse> getAmenities() async {
    return await client.get<AmenitiesResponse>(
      route.amenities,
      parser: (data) => AmenitiesResponse.fromJson(data),
    );
  }

  @override
  Future<TagsResponse> getTags() async {
    return await client.get<TagsResponse>(
      route.tags,
      parser: (data) => TagsResponse.fromJson(data),
    );
  }

  @override
  Future<AccessibilityFeaturesResponse> getAccessibilityFeatures() async {
    return await client.get<AccessibilityFeaturesResponse>(
      route.accessibilityFeatures,
      parser: (data) => AccessibilityFeaturesResponse.fromJson(data),
    );
  }

  @override
  Future<VehicleTypesResponse> getVehicleTypes() async {
    return await client.get<VehicleTypesResponse>(
      route.vehicleTypes,
      parser: (data) => VehicleTypesResponse.fromJson(data),
    );
  }
}
