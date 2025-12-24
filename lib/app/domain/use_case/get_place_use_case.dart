
import 'package:music_near_me/app/domain/entities/place_entity.dart';
import 'package:music_near_me/app/domain/repository/place_repository.dart';



/// Unified use case to fetch a [PlaceEntity] either by a Places `placeId`
/// or by raw latitude/longitude coordinates.
class GetPlaceUseCase {
  final PlaceRepository _placeRepository;

  GetPlaceUseCase({required PlaceRepository placeRepository})
      : _placeRepository = placeRepository;

  Future<PlaceEntity?> call(GetPlaceParam param) async {
    if (param.placeId != null) {
      return _placeRepository.getPlaceDetails(param.placeId!);
    }
    if (param.lat != null && param.lng != null) {
      return _placeRepository.getPlaceFromLocation(param.lat!, param.lng!);
    }
    // Invalid input
    return null;
  }
}

/// Parameter object to request a place by id or coordinates.
class GetPlaceParam {
  final String? placeId;
  final double? lat;
  final double? lng;

  const GetPlaceParam._({this.placeId, this.lat, this.lng});

  const GetPlaceParam.byPlaceId(String id)
      : this._(placeId: id, lat: null, lng: null);

  const GetPlaceParam.byLatLng(double latitude, double longitude)
      : this._(placeId: null, lat: latitude, lng: longitude);
}


