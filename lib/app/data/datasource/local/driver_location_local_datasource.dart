import '../../../di/service_locator.dart';
import '../../../domain/entities/place_entity.dart';
import 'storage/storage_key.dart';
import 'storage/storage_service.dart';

/// Contract for reading and persisting a Driver Location locally.
abstract class DriverLocationLocalDataSource {
  /// Reads the stored driver location, or null if none.
  Future<PlaceEntity?> getDriverLocation();

  /// Saves or updates the stored driver location.
  Future<void> updateAndSave(PlaceEntity driverLocation);

  /// Clears the stored driver location.
  Future<void> clear();
}

/// A [DriverLocationLocalDataSource] backed by [StorageService], without in-memory caching.
class DriverLocationLocalDataSourceImpl implements DriverLocationLocalDataSource {
  late final StorageService _storage = inject<StorageService>();

  // SharedPrefDriverLocationLocalDataSource();

  @override
  Future<PlaceEntity?> getDriverLocation() {
    return _storage.read<PlaceEntity>(
      StorageKey.driveLocation,
      (json) => PlaceEntity.fromJson(json),
    );
  }

  @override
  Future<void> updateAndSave(PlaceEntity driverLocation) {
    return _storage.save(StorageKey.driveLocation, driverLocation);
  }

  @override
  Future<void> clear() {
    return _storage.clear(StorageKey.driveLocation);
  }
} 