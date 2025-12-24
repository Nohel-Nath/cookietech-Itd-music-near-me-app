
import 'package:music_near_me/app/domain/entities/place_entity.dart';




abstract class DriverLocationRepository {
  /// fetching driver location data
  Future<PlaceEntity?> getDriverLocation({bool forceRefresh = false});

  /// save driver location
  Future<void> saveDriverLocation(PlaceEntity? driverLocation);

  /// clear driver location
  Future<void> clearDriverLocation();
} 