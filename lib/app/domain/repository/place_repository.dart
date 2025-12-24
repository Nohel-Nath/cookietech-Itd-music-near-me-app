
import 'package:music_near_me/app/domain/entities/place_entity.dart';




abstract class PlaceRepository {
  Future<List<PlaceEntity>> searchPlaces(String query);
  Future<PlaceEntity?> getPlaceDetails(String placeId);
  Future<PlaceEntity?> getPlaceFromLocation(double lat, double lng);
}