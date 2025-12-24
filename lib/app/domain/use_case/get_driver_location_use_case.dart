  
import 'package:music_near_me/app/domain/entities/place_entity.dart';
import 'package:music_near_me/app/domain/repository/driver_location_repository.dart';

class GetDriverLocationUseCase {
  final DriverLocationRepository _driverLocationRepository;

  GetDriverLocationUseCase({
    required DriverLocationRepository driverLocationRepository,
  }) : _driverLocationRepository = driverLocationRepository;

  Future<PlaceEntity?> call({bool forceRefresh = false}) async {
    return await _driverLocationRepository.getDriverLocation(forceRefresh: forceRefresh);
  }
}
