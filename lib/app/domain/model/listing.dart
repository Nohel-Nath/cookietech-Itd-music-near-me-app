import 'dart:math';
import 'package:equatable/equatable.dart';

import 'package:music_near_me/app/domain/model/amenity.dart';
import 'package:music_near_me/app/domain/model/listing_tag.dart';
import 'package:music_near_me/app/domain/model/accessibility_feature.dart';
import 'package:music_near_me/app/domain/model/vehicle_type.dart';


class Listing extends Equatable {
  final String title;
  final String description;
  final List<String> images;
  final String addressLine1;
  final String addressLine2;
  final String city;
  final String state;
  final String postalCode;
  final String country;
  final double latitude;
  final double longitude;
  final String spaceType;
  final int totalSpaces;
  final String parkingType;
  final double hourlyRate;
  final double dailyRate;
  final double weeklyRate;
  final double monthlyRate;
  final String defaultAvailabilityStartTime;
  final String defaultAvailabilityEndTime;
  final bool is247Available;
  final String id;
  final String hostId;
  final String createdAt;
  final String updatedAt;
  final double rating;
  final int reviewCount;
  final List<Amenity> amenities;
  final List<ListingTag> tags;
  final List<AccessibilityFeature> accessibilityFeatures;
  final List<VehicleType> vehicleTypes;
  final String? distance;
  final String status;

  const Listing({
    required this.title,
    required this.description,
    required this.images,
    required this.addressLine1,
    required this.addressLine2,
    required this.city,
    required this.state,
    required this.postalCode,
    required this.country,
    required this.latitude,
    required this.longitude,
    required this.spaceType,
    required this.totalSpaces,
    required this.parkingType,
    required this.hourlyRate,
    required this.dailyRate,
    required this.weeklyRate,
    required this.monthlyRate,
    required this.defaultAvailabilityStartTime,
    required this.defaultAvailabilityEndTime,
    required this.is247Available,
    required this.id,
    required this.hostId,
    required this.createdAt,
    required this.updatedAt,
    required this.rating,
    required this.reviewCount,
    required this.amenities,
    required this.tags,
    required this.accessibilityFeatures,
    required this.vehicleTypes,
    this.distance,
    this.status = 'active',
  });

  @override
  List<Object?> get props => [
        title,
        description,
        images,
        addressLine1,
        addressLine2,
        city,
        state,
        postalCode,
        country,
        latitude,
        longitude,
        spaceType,
        totalSpaces,
        parkingType,
        hourlyRate,
        dailyRate,
        weeklyRate,
        monthlyRate,
        defaultAvailabilityStartTime,
        defaultAvailabilityEndTime,
        is247Available,
        id,
        hostId,
        createdAt,
        updatedAt,
        rating,
        reviewCount,
        amenities,
        tags,
        accessibilityFeatures,
        vehicleTypes,
        distance,
        status,
      ];

  @override
  String toString() {
    return 'Listing(id: $id, title: $title, parkingType: $parkingType)';
  }

  /// Returns a formatted address string
  String getFormattedAddress() {
    final parts = <String>[];
    
    if (addressLine1.isNotEmpty) {
      parts.add(addressLine1);
    }
    
    if (addressLine2.isNotEmpty) {
      parts.add(addressLine2);
    }
    
    if (city.isNotEmpty) {
      parts.add(city);
    }

    if (state.isNotEmpty) {
      parts.add(state);
    }

    if (postalCode.isNotEmpty) {
      parts.add(postalCode);
    }

    if (country.isNotEmpty) {
      parts.add(country);
    }
    
    return parts.join(', ');
  }

  /// Calculates the distance from given coordinates to this listing's location
  /// Uses the Haversine formula to calculate the great-circle distance
  /// Returns the distance in miles as a formatted string
  String getDistanceFrom(double fromLatitude, double fromLongitude) {
    const double earthRadiusKm = 6371.0; // Earth's radius in kilometers
    const double kmToMiles = 0.621371; // Conversion factor from km to miles

    // Convert degrees to radians
    final double lat1Rad = fromLatitude * (pi / 180);
    final double lon1Rad = fromLongitude * (pi / 180);
    final double lat2Rad = latitude * (pi / 180);
    final double lon2Rad = longitude * (pi / 180);

    // Haversine formula
    final double dLat = lat2Rad - lat1Rad;
    final double dLon = lon2Rad - lon1Rad;

    final double a = sin(dLat / 2) * sin(dLat / 2) +
        cos(lat1Rad) * cos(lat2Rad) * sin(dLon / 2) * sin(dLon / 2);
    
    final double c = 2 * atan2(sqrt(a), sqrt(1 - a));
    final double distanceKm = earthRadiusKm * c;
    
    // Convert to miles
    final double distanceMiles = distanceKm * kmToMiles;
    
    // Format the result
    if (distanceMiles < 0.1) {
      return '< 0.1 Miles';
    } else if (distanceMiles < 1.0) {
      return '${distanceMiles.toStringAsFixed(1)} Miles';
    } else if (distanceMiles < 10.0) {
      return '${distanceMiles.toStringAsFixed(1)} Miles';
    } else {
      return '${distanceMiles.round()} Miles';
    }
  }

  /// Creates a copy of this listing with the given fields replaced with new values
  Listing copyWith({
    String? title,
    String? description,
    List<String>? images,
    String? addressLine1,
    String? addressLine2,
    String? city,
    String? state,
    String? postalCode,
    String? country,
    double? latitude,
    double? longitude,
    String? spaceType,
    int? totalSpaces,
    String? parkingType,
    double? hourlyRate,
    double? dailyRate,
    double? weeklyRate,
    double? monthlyRate,
    String? defaultAvailabilityStartTime,
    String? defaultAvailabilityEndTime,
    bool? is247Available,
    String? id,
    String? hostId,
    String? createdAt,
    String? updatedAt,
    double? rating,
    int? reviewCount,
    List<Amenity>? amenities,
    List<ListingTag>? tags,
    List<AccessibilityFeature>? accessibilityFeatures,
    List<VehicleType>? vehicleTypes,
    String? distance,
    String? status,
  }) {
    return Listing(
      title: title ?? this.title,
      description: description ?? this.description,
      images: images ?? this.images,
      addressLine1: addressLine1 ?? this.addressLine1,
      addressLine2: addressLine2 ?? this.addressLine2,
      city: city ?? this.city,
      state: state ?? this.state,
      postalCode: postalCode ?? this.postalCode,
      country: country ?? this.country,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      spaceType: spaceType ?? this.spaceType,
      totalSpaces: totalSpaces ?? this.totalSpaces,
      parkingType: parkingType ?? this.parkingType,
      hourlyRate: hourlyRate ?? this.hourlyRate,
      dailyRate: dailyRate ?? this.dailyRate,
      weeklyRate: weeklyRate ?? this.weeklyRate,
      monthlyRate: monthlyRate ?? this.monthlyRate,
      defaultAvailabilityStartTime: defaultAvailabilityStartTime ?? this.defaultAvailabilityStartTime,
      defaultAvailabilityEndTime: defaultAvailabilityEndTime ?? this.defaultAvailabilityEndTime,
      is247Available: is247Available ?? this.is247Available,
      id: id ?? this.id,
      hostId: hostId ?? this.hostId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      amenities: amenities ?? this.amenities,
      tags: tags ?? this.tags,
      accessibilityFeatures: accessibilityFeatures ?? this.accessibilityFeatures,
      vehicleTypes: vehicleTypes ?? this.vehicleTypes,
      distance: distance ?? this.distance,
      status: status ?? this.status,
    );
  }
}
