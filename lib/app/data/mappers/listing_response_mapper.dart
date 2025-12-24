import 'package:music_near_me/app/data/datasource/remote/model/response/create_listing_response.dart';
import 'package:music_near_me/app/data/mappers/reference_response_mapper.dart';
import 'package:music_near_me/app/domain/model/listing.dart';


extension CreateListingResponseMapper on CreateListingResponse {
  Listing toDomain() {
    return listing.toDomain();
  }
}

extension ListingDataMapper on ListingData {
  Listing toDomain() {
    return Listing(
      title: title,
      description: description,
      images: images,
      addressLine1: addressLine1,
      addressLine2: addressLine2,
      city: city,
      state: state,
      postalCode: postalCode,
      country: country,
      latitude: double.tryParse(latitude) ?? 0.0,
      longitude: double.tryParse(longitude) ?? 0.0,
      spaceType: spaceType,
      totalSpaces: totalSpaces,
      parkingType: parkingType,
      hourlyRate: double.tryParse(hourlyRate) ?? 0.0,
      dailyRate: double.tryParse(dailyRate) ?? 0.0,
      weeklyRate: double.tryParse(weeklyRate) ?? 0.0,
      monthlyRate: double.tryParse(monthlyRate) ?? 0.0,
      defaultAvailabilityStartTime: defaultAvailabilityStartTime,
      defaultAvailabilityEndTime: defaultAvailabilityEndTime,
      is247Available: is247Available,
      id: id,
      hostId: hostId,
      createdAt: createdAt,
      updatedAt: updatedAt,
      rating: rating,
      reviewCount: reviewCount,
      amenities: amenities.toDomain(),
      tags: tags.toDomain(),
      accessibilityFeatures: accessibilityFeatures.toDomain(),
      vehicleTypes: vehicleTypes.toDomain(),
      status: status,
    );
  }

}
