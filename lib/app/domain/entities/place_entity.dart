
import 'package:music_near_me/app/data/datasource/local/storage/storable.dart';




class PlaceEntity implements Storable {
  final String placeId;
  final String name;
  final String? addressLine1;
  final String? addressLine2;
  final String? city;
  final String? state;
  final String? postalCode;
  final String? country;
  final double? lat;
  final double? lng;

  PlaceEntity({
    required this.placeId,
    required this.name,
    this.addressLine1,
    this.addressLine2,
    this.city,
    this.state,
    this.postalCode,
    this.country,
    this.lat,
    this.lng,
  });

  PlaceEntity.empty() : this(placeId: '', name: 'Select Location');

  PlaceEntity copyWith({
    String? placeId,
    String? name,
    String? addressLine1,
    String? addressLine2,
    String? city,
    String? state,
    String? postalCode,
    String? country,
    double? lat,
    double? lng,
  }) {
    return PlaceEntity(
      placeId: placeId ?? this.placeId,
      name: name ?? this.name,
      addressLine1: addressLine1 ?? this.addressLine1,
      addressLine2: addressLine2 ?? this.addressLine2,
      city: city ?? this.city,
      state: state ?? this.state,
      postalCode: postalCode ?? this.postalCode,
      country: country ?? this.country,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'placeId': placeId,
      'name': name,
      'addressLine1': addressLine1,
      'addressLine2': addressLine2,
      'city': city,
      'state': state,
      'postalCode': postalCode,
      'country': country,
      'lat': lat,
      'lng': lng,
    };
  }

  // from json
  factory PlaceEntity.fromJson(Map<String, dynamic> json) {
    return PlaceEntity(
      placeId: json['placeId'] as String,
      name: json['name'] as String,
      addressLine1: json['addressLine1'] as String?,
      addressLine2: json['addressLine2'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      postalCode: json['postalCode'] as String?,
      country: json['country'] as String?,
      lat: (json['lat'] as num?)?.toDouble(),
      lng: (json['lng'] as num?)?.toDouble(),
    );
  }

  /// Returns the first 3 words of the name
  String get displayName {
    final words = name.trim().split(' ');
    final firstThreeWords = words.take(3).join(' ');
    return firstThreeWords;
  }

  /// Returns a formatted address from the individual components
  String get formattedAddress {
    final parts = <String>[];
    
    if (addressLine1?.isNotEmpty == true) parts.add(addressLine1!);
    if (addressLine2?.isNotEmpty == true) parts.add(addressLine2!);
    if (city?.isNotEmpty == true) parts.add(city!);
    if (state?.isNotEmpty == true) parts.add(state!);
    if (postalCode?.isNotEmpty == true) parts.add(postalCode!);
    if (country?.isNotEmpty == true) parts.add(country!);
    
    return parts.join(', ');
  }
}
