import 'package:equatable/equatable.dart';

class AiContentGenerationRequest extends Equatable {
  final String generationType;
  final AiContentContext context;
  final Map<String, dynamic> options;

  const AiContentGenerationRequest({
    required this.generationType,
    required this.context,
    this.options = const {},
  });

  Map<String, dynamic> toJson() {
    return {
      'generation_type': generationType,
      'context': context.toJson(),
      'options': options,
    };
  }

  @override
  List<Object?> get props => [
        generationType,
        context,
        options,
      ];
}

class AiContentContext extends Equatable {
  final String location;
  final String addressLine2;
  final String city;
  final String state;
  final String postalCode;
  final String country;
  final String latitude;
  final String longitude;
  final String spaceType;
  final String parkingType;
  final List<String> amenities;
  final List<String> nearbyLandmarks;
  final List<String> accessibilityFeatures;
  final int totalSpaces;
  final bool is247;
  final List<String> locationTags;
  final List<String> allowedVehicleTypes;

  const AiContentContext({
    required this.location,
    required this.addressLine2,
    required this.city,
    required this.state,
    required this.postalCode,
    required this.country,
    required this.latitude,
    required this.longitude,
    required this.spaceType,
    required this.parkingType,
    required this.amenities,
    required this.nearbyLandmarks,
    required this.accessibilityFeatures,
    required this.totalSpaces,
    required this.is247,
    required this.locationTags,
    required this.allowedVehicleTypes,
  });

  Map<String, dynamic> toJson() {
    return {
      'location': location,
      'address_line_2': addressLine2,
      'city': city,
      'state': state,
      'postal_code': postalCode,
      'country': country,
      'latitude': latitude,
      'longitude': longitude,
      'space_type': spaceType,
      'parking_type': parkingType,
      'amenities': amenities,
      'nearby_landmarks': nearbyLandmarks,
      'accessibility_features': accessibilityFeatures,
      'total_spaces': totalSpaces,
      'is_24_7': is247,
      'location_tags': locationTags,
      'allowed_vehicle_types': allowedVehicleTypes,
    };
  }

  @override
  List<Object?> get props => [
        location,
        addressLine2,
        city,
        state,
        postalCode,
        country,
        latitude,
        longitude,
        spaceType,
        parkingType,
        amenities,
        nearbyLandmarks,
        accessibilityFeatures,
        totalSpaces,
        is247,
        locationTags,
        allowedVehicleTypes,
      ];
}
