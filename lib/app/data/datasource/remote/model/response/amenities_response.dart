class AmenityResponse {
  final String id;
  final String name;
  final String icon;

  AmenityResponse({required this.id, required this.name, required this.icon});

  factory AmenityResponse.fromJson(Map<String, dynamic> json) {
    return AmenityResponse(
      id: json['id'] as String,
      name: json['name'] as String,
      icon: json['icon'] as String,
    );
  }

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'icon': icon};
}

class AmenitiesResponse {
  final List<AmenityResponse> amenities;

  AmenitiesResponse({required this.amenities});

  factory AmenitiesResponse.fromJson(dynamic json) {
    final jsonList = json as List<dynamic>;
    return AmenitiesResponse(
      amenities:
          jsonList.map((item) => AmenityResponse.fromJson(item as Map<String, dynamic>)).toList(),
    );
  }

  List<Map<String, dynamic>> toJson() {
    return amenities.map((amenity) => amenity.toJson()).toList();
  }
}
