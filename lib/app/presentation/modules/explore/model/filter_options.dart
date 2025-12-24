import 'package:music_near_me/app/domain/model/parking_type.dart';
import 'package:music_near_me/app/domain/model/space_type.dart';

enum SortBy {
  recommended('Recommended'),
  distance('Distance'),
  priceLowToHigh('Price: Low to High'),
  priceHighToLow('Price: High to Low');

  final String displayName;
  const SortBy(this.displayName);
}

class FilterOptions {
  final SortBy sortBy;
  final double minPrice;
  final double maxPrice;
  final Set<SpaceType> spaceTypes;
  final Set<ParkingType> parkingTypes;
  final Set<String> amenityNames;
  final Set<String> accessibilityFeatureNames;
  final bool isAvailable24x7;

  const FilterOptions({
    this.sortBy = SortBy.recommended,
    this.minPrice = 0.0,
    this.maxPrice = 100.0,
    this.spaceTypes = const {},
    this.parkingTypes = const {},
    this.amenityNames = const {},
    this.accessibilityFeatureNames = const {},
    this.isAvailable24x7 = false,
  });

  FilterOptions copyWith({
    SortBy? sortBy,
    double? minPrice,
    double? maxPrice,
    Set<SpaceType>? spaceTypes,
    Set<ParkingType>? parkingTypes,
    Set<String>? amenityNames,
    Set<String>? accessibilityFeatureNames,
    bool? isAvailable24x7,
  }) {
    return FilterOptions(
      sortBy: sortBy ?? this.sortBy,
      minPrice: minPrice ?? this.minPrice,
      maxPrice: maxPrice ?? this.maxPrice,
      spaceTypes: spaceTypes ?? this.spaceTypes,
      parkingTypes: parkingTypes ?? this.parkingTypes,
      amenityNames: amenityNames ?? this.amenityNames,
      accessibilityFeatureNames: accessibilityFeatureNames ?? this.accessibilityFeatureNames,
      isAvailable24x7: isAvailable24x7 ?? this.isAvailable24x7,
    );
  }

  bool get hasActiveFilters {
    return sortBy != SortBy.recommended ||
        minPrice != 0.0 ||
        maxPrice != 100.0 ||
        spaceTypes.isNotEmpty ||
        parkingTypes.isNotEmpty ||
        amenityNames.isNotEmpty ||
        accessibilityFeatureNames.isNotEmpty ||
        isAvailable24x7;
  }

  static const FilterOptions empty = FilterOptions();

  @override
  String toString() {
    return 'FilterOptions('
        'sortBy: $sortBy, '
        'minPrice: $minPrice, '
        'maxPrice: $maxPrice, '
        'spaceTypes: $spaceTypes, '
        'parkingTypes: $parkingTypes, '
        'amenityNames: $amenityNames, '
        'accessibilityFeatureNames: $accessibilityFeatureNames, '
        'isAvailable24x7: $isAvailable24x7)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FilterOptions &&
        other.sortBy == sortBy &&
        other.minPrice == minPrice &&
        other.maxPrice == maxPrice &&
        other.spaceTypes == spaceTypes &&
        other.parkingTypes == parkingTypes &&
        other.amenityNames == amenityNames &&
        other.accessibilityFeatureNames == accessibilityFeatureNames &&
        other.isAvailable24x7 == isAvailable24x7;
  }

  @override
  int get hashCode {
    return Object.hash(
      sortBy,
      minPrice,
      maxPrice,
      spaceTypes,
      parkingTypes,
      amenityNames,
      accessibilityFeatureNames,
      isAvailable24x7,
    );
  }
}
