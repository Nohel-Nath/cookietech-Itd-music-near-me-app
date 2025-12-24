import 'package:music_near_me/app/data/datasource/remote/model/response/place_autocomplete_response.dart';
import 'package:music_near_me/app/domain/entities/place_entity.dart';

/// Mapper extension to convert autocomplete response to domain entities
extension PlaceAutocompleteMapper on PlaceAutocompleteResponse {
  /// Converts all placePrediction entries into [PlaceEntity]s
  List<PlaceEntity> toPlaceEntities() {
    return suggestions
        .where((s) => s.placePrediction != null)
        .map((s) {
      final p = s.placePrediction!;
      // Split the full text into name and address parts
      final parts = p.text.text.split(',').map((e) => e.trim()).toList();
      final name = parts.first;
      final formattedAddr = parts.length > 1
          ? parts.sublist(1).join(', ')
          : null;
      return PlaceEntity(
        placeId: p.placeId,
        name: name,
        // For autocomplete, we don't have detailed address components yet
        // These will be populated when getPlaceDetails is called
        addressLine1: formattedAddr, // Use the remaining text as addressLine1
        addressLine2: null,
        city: null,
        state: null,
        postalCode: null,
        country: null,
        lat: null,
        lng: null,
      );
    })
        .toList();
  }
}