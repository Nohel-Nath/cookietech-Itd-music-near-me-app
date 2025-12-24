class SearchQueryParam {
  // Sort options constants
  static const String sortByCreatedAt = 'created_at';
  static const String sortByHourlyRate = 'hourly_rate';
  static const String sortByDailyRate = 'daily_rate';
  
  static const String sortOrderAsc = 'asc';
  static const String sortOrderDesc = 'desc';

  // Required fields
  final int page;
  final int size;
  final String sortBy;
  final String sortOrder;

  // Optional fields
  final double? latitude;
  final double? longitude;
  final double? radiusKm;
  final String? city;
  final String? state;
  final double? maxHourlyRate;
  final double? minHourlyRate;
  final double? maxDailyRate;
  final bool? is247Available;
  final String? spaceTypes;
  final String? parkingTypes;
  final String? amenityNames;
  final String? startDatetime;
  final String? endDatetime;
  final String? category;
  final String? excludeUserId;

  const SearchQueryParam({
    required this.page,
    required this.size,
    required this.sortBy,
    required this.sortOrder,
    this.latitude,
    this.longitude,
    this.radiusKm,
    this.city,
    this.state,
    this.maxHourlyRate,
    this.minHourlyRate,
    this.maxDailyRate,
    this.is247Available,
    this.spaceTypes,
    this.parkingTypes,
    this.amenityNames,
    this.startDatetime,
    this.endDatetime,
    this.category,
    this.excludeUserId
  });

  /// Factory constructor for common search with default values
  factory SearchQueryParam.defaultSearch({
    int page = 1,
    int size = 20,
    String sortBy = sortByCreatedAt,
    String sortOrder = sortOrderDesc,
  }) {
    return SearchQueryParam(
      page: page,
      size: size,
      sortBy: sortBy,
      sortOrder: sortOrder,
    );
  }

  /// Factory constructor for location-based search
  factory SearchQueryParam.locationSearch({
    required double latitude,
    required double longitude,
    double radiusKm = 50.0,
    int page = 1,
    int size = 20,
    String sortBy = sortByCreatedAt,
    String sortOrder = sortOrderDesc,
  }) {
    return SearchQueryParam(
      page: page,
      size: size,
      sortBy: sortBy,
      sortOrder: sortOrder,
      latitude: latitude,
      longitude: longitude,
      radiusKm: radiusKm,
    );
  }

  /// Factory constructor for city/state search
  factory SearchQueryParam.citySearch({
    required String city,
    String? state,
    int page = 1,
    int size = 20,
    String sortBy = sortByCreatedAt,
    String sortOrder = sortOrderDesc,
  }) {
    return SearchQueryParam(
      page: page,
      size: size,
      sortBy: sortBy,
      sortOrder: sortOrder,
      city: city,
      state: state,
    );
  }

  /// Convert to query parameters map
  Map<String, dynamic> toQueryParameters() {
    final Map<String, dynamic> params = {
      'page': page,
      'size': size,
      'sort_by': sortBy,
      'sort_order': sortOrder,
    };

    // Add optional parameters only if they are not null
    if (latitude != null) params['latitude'] = latitude;
    if (longitude != null) params['longitude'] = longitude;
    if (radiusKm != null) params['radius_km'] = radiusKm;
    if (city != null && city!.isNotEmpty) params['city'] = city;
    if (state != null && state!.isNotEmpty) params['state'] = state;
    if (maxHourlyRate != null) params['max_hourly_rate'] = maxHourlyRate;
    if (minHourlyRate != null) params['min_hourly_rate'] = minHourlyRate;
    if (maxDailyRate != null) params['max_daily_rate'] = maxDailyRate;
    if (is247Available != null) params['is_24_7_available'] = is247Available;
    if (spaceTypes != null && spaceTypes!.isNotEmpty) params['space_types'] = spaceTypes;
    if (parkingTypes != null && parkingTypes!.isNotEmpty) params['parking_types'] = parkingTypes;
    if (amenityNames != null && amenityNames!.isNotEmpty) params['amenity_names'] = amenityNames;
    if (startDatetime != null && startDatetime!.isNotEmpty) params['start_datetime'] = startDatetime;
    if (endDatetime != null && endDatetime!.isNotEmpty) params['end_datetime'] = endDatetime;
    if (category != null && category!.isNotEmpty) params['category'] = category;
    if (excludeUserId != null) params['exclude_user_id'] = excludeUserId;

    return params;
  }

  /// Create a copy with updated values
  SearchQueryParam copyWith({
    int? page,
    int? size,
    String? sortBy,
    String? sortOrder,
    double? latitude,
    double? longitude,
    double? radiusKm,
    String? city,
    String? state,
    double? maxHourlyRate,
    double? minHourlyRate,
    double? maxDailyRate,
    bool? is247Available,
    String? spaceTypes,
    String? parkingTypes,
    String? amenityNames,
    String? startDatetime,
    String? endDatetime,
    String? category,
    String? excludeUserId,
  }) {
    return SearchQueryParam(
      page: page ?? this.page,
      size: size ?? this.size,
      sortBy: sortBy ?? this.sortBy,
      sortOrder: sortOrder ?? this.sortOrder,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      radiusKm: radiusKm ?? this.radiusKm,
      city: city ?? this.city,
      state: state ?? this.state,
      maxHourlyRate: maxHourlyRate ?? this.maxHourlyRate,
      minHourlyRate: minHourlyRate ?? this.minHourlyRate,
      maxDailyRate: maxDailyRate ?? this.maxDailyRate,
      is247Available: is247Available ?? this.is247Available,
      spaceTypes: spaceTypes ?? this.spaceTypes,
      parkingTypes: parkingTypes ?? this.parkingTypes,
      amenityNames: amenityNames ?? this.amenityNames,
      startDatetime: startDatetime ?? this.startDatetime,
      endDatetime: endDatetime ?? this.endDatetime,
      category: category ?? this.category,
      excludeUserId: excludeUserId ?? this.excludeUserId,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SearchQueryParam &&
        other.page == page &&
        other.size == size &&
        other.sortBy == sortBy &&
        other.sortOrder == sortOrder &&
        other.latitude == latitude &&
        other.longitude == longitude &&
        other.radiusKm == radiusKm &&
        other.city == city &&
        other.state == state &&
        other.maxHourlyRate == maxHourlyRate &&
        other.minHourlyRate == minHourlyRate &&
        other.maxDailyRate == maxDailyRate &&
        other.is247Available == is247Available &&
        other.spaceTypes == spaceTypes &&
        other.parkingTypes == parkingTypes &&
        other.amenityNames == amenityNames &&
        other.startDatetime == startDatetime &&
        other.endDatetime == endDatetime &&
        other.category == category;
  }

  @override
  int get hashCode {
    return Object.hash(
      page,
      size,
      sortBy,
      sortOrder,
      latitude,
      longitude,
      radiusKm,
      city,
      state,
      maxHourlyRate,
      minHourlyRate,
      maxDailyRate,
      is247Available,
      spaceTypes,
      parkingTypes,
      amenityNames,
      startDatetime,
      endDatetime,
      category
    );
  }

  @override
  String toString() {
    return 'SearchQueryParam(page: $page, size: $size, sortBy: $sortBy, sortOrder: $sortOrder, latitude: $latitude, longitude: $longitude, radiusKm: $radiusKm, city: $city, state: $state, maxHourlyRate: $maxHourlyRate, minHourlyRate: $minHourlyRate, maxDailyRate: $maxDailyRate, is247Available: $is247Available, spaceTypes: $spaceTypes, parkingTypes: $parkingTypes, amenityNames: $amenityNames, startDatetime: $startDatetime, endDatetime: $endDatetime, category: $category)';
  }
}
