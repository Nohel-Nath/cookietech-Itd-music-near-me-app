
import 'package:music_near_me/app/domain/entities/place_entity.dart';
import 'package:music_near_me/app/domain/repository/place_repository.dart';

class SearchPlacesUseCase {
  final PlaceRepository _repository;

  SearchPlacesUseCase(this._repository);

  Future<List<PlaceEntity>> call(String query) async {
    return await _repository.searchPlaces(query);
  }
}