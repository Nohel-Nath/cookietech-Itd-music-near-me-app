
import 'package:music_near_me/app/domain/entities/place_entity.dart';
import 'package:music_near_me/app/domain/repository/driver_location_repository.dart';
import 'package:music_near_me/app/domain/repository/place_repository.dart';


class CurrentLocationParam {
  final double lat;
  final double lng;

  const CurrentLocationParam({required this.lat, required this.lng});
}

class UpdateCurrentLocationUseCase {
  final PlaceRepository _placeRepository;
  final DriverLocationRepository _driverLocationRepository;

  UpdateCurrentLocationUseCase({
    required PlaceRepository placeRepository,
    required DriverLocationRepository driverLocationRepository,
  }) : _placeRepository = placeRepository,
       _driverLocationRepository = driverLocationRepository;

  Future<PlaceEntity?> call(CurrentLocationParam param) async {
    final placeEntity = await _placeRepository.getPlaceFromLocation(
      param.lat,
      param.lng,
    );
    _driverLocationRepository.saveDriverLocation(placeEntity);
    return placeEntity;
  }
}
