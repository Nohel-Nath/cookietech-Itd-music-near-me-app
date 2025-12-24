// lib/models/place_detail_response.dart

/// Dart models for the Google Places v1 Place Details response
/// Matches the JSON from GET https://places.googleapis.com/v1/places/{placeId}:get

/// Top-level response
class PlaceDetailResponse {
  /// The unique place identifier
  final String id;

  /// The human-readable address
  final String formattedAddress;

  /// Component parts of the address
  final List<AddressComponent> addressComponents;

  /// Geographic coordinates
  final Location location;

  /// Localized display name for the place
  final DisplayName displayName;

  PlaceDetailResponse({
    required this.id,
    required this.formattedAddress,
    required this.addressComponents,
    required this.location,
    required this.displayName,
  });

  factory PlaceDetailResponse.fromJson(dynamic json) {
    return PlaceDetailResponse(
      id: json['id'] as String? ?? '',
      formattedAddress: json['formattedAddress'] as String? ?? '',
      addressComponents:
          (json['addressComponents'] as List<dynamic>?)
              ?.cast<Map<String, dynamic>>()
              .map(AddressComponent.fromJson)
              .toList() ??
          [],
      location: Location.fromJson(json['location'] as Map<String, dynamic>? ?? {}),
      displayName: DisplayName.fromJson(json['displayName'] as Map<String, dynamic>? ?? {}),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'formattedAddress': formattedAddress,
    'addressComponents': addressComponents.map((c) => c.toJson()).toList(),
    'location': location.toJson(),
    'displayName': displayName.toJson(),
  };
}

/// A single component of an address
class AddressComponent {
  /// Full text of this component
  final String longText;

  /// Abbreviated text of this component
  final String shortText;

  /// Types describing this component (e.g. country, postal_code)
  final List<String> types;

  /// Language code for this text
  final String languageCode;

  AddressComponent({
    required this.longText,
    required this.shortText,
    required this.types,
    required this.languageCode,
  });

  factory AddressComponent.fromJson(Map<String, dynamic> json) {
    return AddressComponent(
      longText: json['longText'] as String? ?? '',
      shortText: json['shortText'] as String? ?? '',
      types: (json['types'] as List<dynamic>?)?.cast<String>() ?? [],
      languageCode: json['languageCode'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'longText': longText,
    'shortText': shortText,
    'types': types,
    'languageCode': languageCode,
  };
}

/// Geographic coordinates pair
class Location {
  final double latitude;
  final double longitude;

  Location({required this.latitude, required this.longitude});

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() => {'latitude': latitude, 'longitude': longitude};
}

/// Localized name text
class DisplayName {
  /// The display string
  final String text;

  /// IETF language tag (e.g. "en")
  final String languageCode;

  DisplayName({required this.text, required this.languageCode});

  factory DisplayName.fromJson(Map<String, dynamic> json) {
    return DisplayName(
      text: json['text'] as String? ?? '',
      languageCode: json['languageCode'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {'text': text, 'languageCode': languageCode};
}

/// Extension to map the API response to your domain entity
// extension PlaceDetailResponseMapper on PlaceDetailResponse {
//   PlaceEntity toPlaceEntity() {
//     return PlaceEntity(
//       placeId: id,
//       name: displayName.text,
//       formattedAddress: formattedAddress,
//       lat: location.latitude,
//       lng: location.longitude,
//     );
//   }
// }
