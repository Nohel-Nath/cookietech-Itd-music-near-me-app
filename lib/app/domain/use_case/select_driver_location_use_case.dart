import 'package:music_near_me/app/domain/entities/place_entity.dart';
import 'package:music_near_me/app/domain/repository/driver_location_repository.dart';
import 'package:music_near_me/app/domain/repository/place_repository.dart';


class SelectDriverLocationUseCase {
  final PlaceRepository _placeRepository;
  final DriverLocationRepository _driverLocationRepository;

  SelectDriverLocationUseCase({
    required PlaceRepository placeRepository,
    required DriverLocationRepository driverLocationRepository,
  }) : _placeRepository = placeRepository,
       _driverLocationRepository = driverLocationRepository;

  Future<PlaceEntity?> call(String placeId) async {
    final placeEntity = await _placeRepository.getPlaceDetails(placeId);
    _driverLocationRepository.saveDriverLocation(placeEntity);
    return placeEntity;
  }
}
