import 'package:music_near_me/app/data/datasource/local/driver_location_local_datasource.dart';
import 'package:music_near_me/app/domain/entities/place_entity.dart';
import 'package:music_near_me/app/domain/repository/driver_location_repository.dart';

class DriverLocationRepositoryImpl extends DriverLocationRepository {
  final DriverLocationLocalDataSource _localDataSource;

  PlaceEntity? _driverLocation;

  DriverLocationRepositoryImpl({
    required DriverLocationLocalDataSource localDataSource,
  }) : _localDataSource = localDataSource;

  @override
  Future<PlaceEntity?> getDriverLocation({bool forceRefresh = false}) async {
    if (forceRefresh) {
      _driverLocation = await _getFromLocal();
    }
    _driverLocation ??= await _getFromLocal();

    return _driverLocation;
  }

  Future<PlaceEntity?> _getFromLocal() async {
    return await _localDataSource.getDriverLocation();
  }

  @override
  Future<void> saveDriverLocation(PlaceEntity? driverLocation) async {
    _driverLocation = driverLocation;
    if (driverLocation != null) {
      await _localDataSource.updateAndSave(driverLocation);
    }
  }

  @override
  Future<void> clearDriverLocation() async {
    _driverLocation = null;
    await _localDataSource.clear();
  }
}
