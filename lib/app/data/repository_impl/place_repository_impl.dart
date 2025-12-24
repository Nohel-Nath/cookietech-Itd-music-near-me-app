import 'package:music_near_me/app/data/datasource/remote/model/request/place_autocomplete_request.dart';
import 'package:music_near_me/app/data/datasource/remote/place_remote_datasource.dart';
import 'package:music_near_me/app/data/mappers/geocode_response_mapper.dart';
import 'package:music_near_me/app/data/mappers/place_detail_response_mapper.dart';
import 'package:music_near_me/app/data/mappers/place_response_mapper.dart';
import 'package:music_near_me/app/domain/entities/place_entity.dart';
import 'package:music_near_me/app/domain/repository/place_repository.dart';


class PlaceRepositoryImpl implements PlaceRepository {
  final PlaceRemoteDataSource _remoteDataSource;

  PlaceRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<PlaceEntity>> searchPlaces(String query) async {
    final request = PlaceAutocompleteRequest(input: query);
    final response = await _remoteDataSource.searchPlaces(request);
    return response.toPlaceEntities();
  }

  @override
  Future<PlaceEntity?> getPlaceDetails(String placeId) async {
    final response = await _remoteDataSource.getPlaceDetails(placeId);
    return response.toPlaceEntity();
  }

  @override
  Future<PlaceEntity?> getPlaceFromLocation(double lat, double lng) async {
    final response = await _remoteDataSource.getPlaceFromLocation(lat, lng);
    return response.toPlaceEntity();
  }
}
