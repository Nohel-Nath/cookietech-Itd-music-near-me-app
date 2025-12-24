class CreateOrUpdateListingRequest {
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
  final String? defaultAvailabilityStartTime;
  final String? defaultAvailabilityEndTime;
  final bool is247Available;
  final List<String> amenityIds;
  final List<String> tagIds;
  final List<String> accessibilityFeatureIds;
  final List<String> vehicleTypeIds;

  const CreateOrUpdateListingRequest({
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
    required this.amenityIds,
    required this.tagIds,
    required this.accessibilityFeatureIds,
    required this.vehicleTypeIds,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'images': images,
      'address_line_1': addressLine1,
      'address_line_2': addressLine2,
      'city': city,
      'state': state,
      'postal_code': postalCode,
      'country': country,
      'latitude': latitude,
      'longitude': longitude,
      'space_type': spaceType,
      'total_spaces': totalSpaces,
      'parking_type': parkingType,
      'hourly_rate': hourlyRate,
      'daily_rate': dailyRate,
      'weekly_rate': weeklyRate,
      'monthly_rate': monthlyRate,
      'default_availability_start_time': defaultAvailabilityStartTime,
      'default_availability_end_time': defaultAvailabilityEndTime,
      'is_24_7_available': is247Available,
      'amenity_ids': amenityIds,
      'tag_ids': tagIds,
      'accessibility_feature_ids': accessibilityFeatureIds,
      'vehicle_type_ids': vehicleTypeIds,
    };
  }
} 