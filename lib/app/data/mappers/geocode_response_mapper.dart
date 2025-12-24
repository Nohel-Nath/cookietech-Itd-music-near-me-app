  
import 'package:music_near_me/app/data/datasource/remote/model/response/geocode_response.dart';
import 'package:music_near_me/app/domain/entities/place_entity.dart';



extension GeocodeResponseMapper on GeocodeResponse {
  /// Converts the first (most relevant) GeocodingResult into a [PlaceEntity].
  /// Throws if there are no results.
  PlaceEntity toPlaceEntity() {
    if (results.isEmpty) {
      throw StateError('No geocoding results available');
    }

    final best = results.first;
    final loc = best.geometry?.location;

    // Parse address components to extract individual fields
    final addressData = _parseAddressComponents(best.addressComponents);

    return PlaceEntity(
      placeId: best.placeId,
      // Use the formatted address as the "name" here
      name: best.formattedAddress,
      addressLine1: addressData['addressLine1'],
      addressLine2: addressData['addressLine2'],
      city: addressData['city'],
      state: addressData['state'],
      postalCode: addressData['postalCode'],
      country: addressData['country'],
      lat: loc?.lat ?? 0.0,
      lng: loc?.lng ?? 0.0,
    );
  }

  /// Parse Google Geocoding address components into structured address fields
  Map<String, String?> _parseAddressComponents(List<AddressComponent> components) {
    String? streetNumber;
    String? route;
    String? plusCode;
    String? sublocality;
    String? city;
    String? state;
    String? postalCode;
    String? country;
    String? premise;
    String? establishment;

    for (final component in components) {
      final types = component.types;
      
      if (types.contains('street_number')) {
        streetNumber = component.longName;
      } else if (types.contains('route')) {
        route = component.longName;
      } else if (types.contains('plus_code')) {
        plusCode = component.longName;
      } else if (types.contains('premise')) {
        premise = component.longName;
      } else if (types.contains('establishment')) {
        establishment = component.longName;
      } else if (types.contains('sublocality_level_1') || types.contains('sublocality')) {
        sublocality ??= component.longName; // Use first sublocality found
      } else if (types.contains('locality')) {
        city ??= component.longName; // Use first locality found
      } else if (types.contains('administrative_area_level_3')) {
        // Sometimes area level 3 is more specific than locality
        city ??= component.longName;
      } else if (types.contains('administrative_area_level_2')) {
        // Fallback for city if locality not found
        city ??= component.longName;
      } else if (types.contains('administrative_area_level_1')) {
        state = component.longName;
      } else if (types.contains('postal_code')) {
        postalCode = component.longName;
      } else if (types.contains('country')) {
        country = component.longName;
      }
    }

    // Build address line 1 with priority order
    String? addressLine1;
    String? addressLine2;
    
    // Priority 1: Standard street address
    if (streetNumber != null && route != null) {
      addressLine1 = '$streetNumber $route';
    } else if (route != null) {
      addressLine1 = route;
    } else if (streetNumber != null) {
      addressLine1 = streetNumber;
    }
    // Priority 2: Premise or establishment
    else if (premise != null) {
      addressLine1 = premise;
    } else if (establishment != null) {
      addressLine1 = establishment;
    }
    // Priority 3: Plus code (common in areas without traditional addresses)
    else if (plusCode != null) {
      addressLine1 = plusCode;
    }
    
    // Use sublocality as address line 2 when available
    if (sublocality != null && sublocality != city) {
      addressLine2 = sublocality;
    }
    
    // If we still don't have addressLine1, use sublocality
    if (addressLine1 == null && sublocality != null) {
      addressLine1 = sublocality;
      addressLine2 = null; // Don't duplicate
    }
    
    // Ensure we always have city - use sublocality as fallback
    city ??= sublocality;

    return {
      'addressLine1': addressLine1,
      'addressLine2': addressLine2,
      'city': city,
      'state': state,
      'postalCode': postalCode,
      'country': country,
    };
  }
}
