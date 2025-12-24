import 'package:equatable/equatable.dart';

class AiGenerationRequest extends Equatable {
  final String generationType;
  final AiPricingContext context;
  final Map<String, dynamic> options;

  const AiGenerationRequest({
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

class AiPricingContext extends Equatable {
  final String location;
  final String addressLine2;
  final String city;
  final String state;
  final String postalCode;
  final String country;
  final double latitude;
  final double longitude;
  final String neighborhoodType;
  final String spaceType;
  final String parkingType;
  final List<String> amenities;
  final List<String> accessibilityFeatures;
  final List<String> locationTags;
  final List<String> allowedVehicleTypes;
  final int totalSpaces;
  final bool is247;
  final String demandLevel;

  const AiPricingContext({
    required this.location,
    required this.addressLine2,
    required this.city,
    required this.state,
    required this.postalCode,
    required this.country,
    required this.latitude,
    required this.longitude,
    required this.neighborhoodType,
    required this.spaceType,
    required this.parkingType,
    required this.amenities,
    required this.accessibilityFeatures,
    required this.locationTags,
    required this.allowedVehicleTypes,
    required this.totalSpaces,
    required this.is247,
    required this.demandLevel,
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
      'neighborhood_type': neighborhoodType,
      'space_type': spaceType,
      'parking_type': parkingType,
      'amenities': amenities,
      'accessibility_features': accessibilityFeatures,
      'location_tags': locationTags,
      'allowed_vehicle_types': allowedVehicleTypes,
      'total_spaces': totalSpaces,
      'is_24_7': is247,
      'demand_level': demandLevel,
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
        neighborhoodType,
        spaceType,
        parkingType,
        amenities,
        accessibilityFeatures,
        locationTags,
        allowedVehicleTypes,
        totalSpaces,
        is247,
        demandLevel,
      ];
}
