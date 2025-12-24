import 'package:dio/dio.dart';
import 'package:music_near_me/app/data/datasource/remote/client/dio_client.dart';
import 'package:music_near_me/app/data/datasource/remote/end_points.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/place_autocomplete_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/geocode_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/place_autocomplete_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/place_detail_response.dart';


abstract class PlaceRemoteDataSource {
  /// Search for places using Google Places API
  Future<PlaceAutocompleteResponse> searchPlaces(
    PlaceAutocompleteRequest request,
  );

  /// Get place details using Google Places API
  Future<PlaceDetailResponse> getPlaceDetails(String placeId);

  /// Get place from location (reverse geocoding)
  Future<GeocodeResponse> getPlaceFromLocation(double lat, double lng);
}

class PlaceRemoteDataSourceImpl implements PlaceRemoteDataSource {
  final String apiKey;
  late final Options _baseOptions;
  final NetworkClient client;

  PlaceRemoteDataSourceImpl({required this.apiKey, required this.client}) {
    _baseOptions = Options(
      headers: {'Content-Type': 'application/json', 'X-Goog-Api-Key': apiKey},
    );
  }

  @override
  Future<PlaceAutocompleteResponse> searchPlaces(
    PlaceAutocompleteRequest request,
  ) async {
    return await client.post<PlaceAutocompleteResponse>(
      ApiRoutes.placesApi.autocomplete,
      data: request.toJson(),
      queryParameters: {'key': apiKey},
      // options: _baseOptions,
      parser: (data) => PlaceAutocompleteResponse.fromJson(data),
    );
  }

  @override
  Future<PlaceDetailResponse> getPlaceDetails(String placeId) async {
    final options = _baseOptions.copyWith(
      headers: {
        ..._baseOptions.headers ?? {},
        'X-Goog-FieldMask': 'id,displayName,formattedAddress,location,addressComponents',
      },
    );

    return await client.get<PlaceDetailResponse>(
      ApiRoutes.placesApi.placeDetails(placeId),
      queryParameters: {'key': apiKey},
      options: options,
      parser: (data) => PlaceDetailResponse.fromJson(data),
    );
  }

  @override
  Future<GeocodeResponse> getPlaceFromLocation(double lat, double lng) async {
    // Use standard options for geocoding API (no special field mask needed)
    return await client.get<GeocodeResponse>(
      ApiRoutes.placesApi.geocode,
      queryParameters: {'latlng': '$lat,$lng', 'key': apiKey},
      options: _baseOptions,
      parser: (data) => GeocodeResponse.fromJson(data),
    );
  }
}
