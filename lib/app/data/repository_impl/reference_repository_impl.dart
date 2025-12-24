import 'package:music_near_me/app/data/datasource/remote/reference_remote_datasource.dart';
import 'package:music_near_me/app/data/mappers/reference_response_mapper.dart';
import 'package:music_near_me/app/domain/model/amenity.dart';
import 'package:music_near_me/app/domain/model/listing_tag.dart';
import 'package:music_near_me/app/domain/model/accessibility_feature.dart';
import 'package:music_near_me/app/domain/model/vehicle_type.dart';
import 'package:music_near_me/app/domain/repository/reference_repository.dart';


class ReferenceRepositoryImpl implements ReferenceRepository {
  final ReferenceRemoteDataSource _remoteDataSource;

  ReferenceRepositoryImpl({
    required ReferenceRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  @override
  Future<List<Amenity>> getAmenities() async {
    final response = await _remoteDataSource.getAmenities();
    return response.toDomain();
  }

  @override
  Future<List<ListingTag>> getTags() async {
    final response = await _remoteDataSource.getTags();
    return response.toDomain();
  }

  @override
  Future<List<AccessibilityFeature>> getAccessibilityFeatures() async {
    final response = await _remoteDataSource.getAccessibilityFeatures();
    return response.toDomain();
  }

  @override
  Future<List<VehicleType>> getVehicleTypes() async {
    final response = await _remoteDataSource.getVehicleTypes();
    return response.toDomain();
  }
}
