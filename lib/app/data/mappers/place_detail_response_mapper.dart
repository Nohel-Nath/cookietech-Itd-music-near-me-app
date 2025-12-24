import 'package:music_near_me/app/data/datasource/remote/model/response/place_detail_response.dart';
import 'package:music_near_me/app/domain/entities/place_entity.dart';




extension PlaceDetailResponseMapper on PlaceDetailResponse {
  PlaceEntity toPlaceEntity() {
    // Parse address components to extract individual fields
    final addressData = _parseAddressComponents(addressComponents);
    
    return PlaceEntity(
      placeId: id,
      name: displayName.text,
      addressLine1: addressData['addressLine1'],
      addressLine2: addressData['addressLine2'], 
      city: addressData['city'],
      state: addressData['state'],
      postalCode: addressData['postalCode'],
      country: addressData['country'],
      lat: location.latitude,
      lng: location.longitude,
    );
  }

  /// Parse Google Places address components into structured address fields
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
        streetNumber = component.longText;
      } else if (types.contains('route')) {
        route = component.longText;
      } else if (types.contains('plus_code')) {
        plusCode = component.longText;
      } else if (types.contains('premise')) {
        premise = component.longText;
      } else if (types.contains('establishment')) {
        establishment = component.longText;
      } else if (types.contains('sublocality_level_1') || types.contains('sublocality')) {
        sublocality ??= component.longText; // Use first sublocality found
      } else if (types.contains('locality')) {
        city ??= component.longText; // Use first locality found
      } else if (types.contains('administrative_area_level_3')) {
        // Sometimes area level 3 is more specific than locality
        city ??= component.longText;
      } else if (types.contains('administrative_area_level_2')) {
        // Fallback for city if locality not found
        city ??= component.longText;
      } else if (types.contains('administrative_area_level_1')) {
        state = component.longText;
      } else if (types.contains('postal_code')) {
        postalCode = component.longText;
      } else if (types.contains('country')) {
        country = component.longText;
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
