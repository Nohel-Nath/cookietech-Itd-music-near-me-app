class GeocodeResponse {
  final List<GeocodingResult> results;
  final String status;

  GeocodeResponse({
    this.results = const [],
    this.status = '',
  });

  factory GeocodeResponse.fromJson(dynamic json) {
    return GeocodeResponse(
      results: (json['results'] as List<dynamic>?)
              ?.map((e) => GeocodingResult.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      status: json['status'] as String? ?? '',
    );
  }
}

class GeocodingResult {
  final String placeId;
  final String formattedAddress;
  final Geometry? geometry;
  final List<AddressComponent> addressComponents;

  GeocodingResult({
    required this.placeId,
    required this.formattedAddress,
    this.geometry,
    this.addressComponents = const [],
  });

  factory GeocodingResult.fromJson(Map<String, dynamic> json) {
    return GeocodingResult(
      placeId: json['place_id'] as String? ?? '',
      formattedAddress: json['formatted_address'] as String? ?? '',
      geometry: json['geometry'] != null
          ? Geometry.fromJson(json['geometry'] as Map<String, dynamic>)
          : null,
      addressComponents: (json['address_components'] as List<dynamic>?)
              ?.map((e) => AddressComponent.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}

class Geometry {
  final Location? location;

  Geometry({this.location});

  factory Geometry.fromJson(Map<String, dynamic> json) {
    return Geometry(
      location: json['location'] != null
          ? Location.fromJson(json['location'] as Map<String, dynamic>)
          : null,
    );
  }
}

class Location {
  final double lat;
  final double lng;

  Location({required this.lat, required this.lng});

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      lat: (json['lat'] as num?)?.toDouble() ?? 0.0,
      lng: (json['lng'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

class AddressComponent {
  final String longName;
  final String shortName;
  final List<String> types;

  AddressComponent({
    required this.longName,
    required this.shortName,
    required this.types,
  });

  factory AddressComponent.fromJson(Map<String, dynamic> json) {
    return AddressComponent(
      longName: json['long_name'] as String? ?? '',
      shortName: json['short_name'] as String? ?? '',
      types: (json['types'] as List<dynamic>?)?.cast<String>() ?? [],
    );
  }
}
