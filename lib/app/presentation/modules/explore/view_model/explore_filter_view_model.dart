import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/accessibility_feature.dart';
import 'package:music_near_me/app/domain/model/amenity.dart';
import 'package:music_near_me/app/domain/model/parking_type.dart';
import 'package:music_near_me/app/domain/model/space_type.dart';
import 'package:music_near_me/app/domain/use_case/get_accessibility_features_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_amenities_use_case.dart';
import 'package:music_near_me/app/presentation/modules/explore/model/filter_options.dart';
import 'package:music_near_me/app/utlis/log.dart';

class ExploreFilterViewModel extends ViewModel {
  late final GetAmenitiesUseCase _getAmenitiesUseCase = inject<GetAmenitiesUseCase>();
  late final GetAccessibilityFeaturesUseCase _getAccessibilityFeaturesUseCase = inject<GetAccessibilityFeaturesUseCase>();

  // Filter options state
  late final MutableState<FilterOptions> _filterOptions = 
      createMutableState(initialValue: FilterOptions.empty);

  // Data states
  late final MutableListState<Amenity> _amenities = createMutableListState(initialValue: []);
  late final MutableListState<AccessibilityFeature> _accessibilityFeatures = createMutableListState(initialValue: []);

  // Loading states
  late final MutableState<bool> _isLoadingAmenities = createMutableState(initialValue: false);
  late final MutableState<bool> _isLoadingAccessibilityFeatures = createMutableState(initialValue: false);

  // Getters
  DataState<FilterOptions> get filterOptions => _filterOptions;
  DataState<List<Amenity>> get amenities => _amenities;
  DataState<List<AccessibilityFeature>> get accessibilityFeatures => _accessibilityFeatures;
  DataState<bool> get isLoadingAmenities => _isLoadingAmenities;
  DataState<bool> get isLoadingAccessibilityFeatures => _isLoadingAccessibilityFeatures;

  ExploreFilterViewModel() {
    _init();
  }

  void _init() {
    _loadAmenities();
    _loadAccessibilityFeatures();
  }

  Future<void> _loadAmenities() async {
    _isLoadingAmenities.value = true;
    try {
      final amenities = await _getAmenitiesUseCase.execute();
      _amenities.value = amenities;
    } catch (e) {
      Log.error('Error loading amenities: $e');
    } finally {
      _isLoadingAmenities.value = false;
    }
  }

  Future<void> _loadAccessibilityFeatures() async {
    _isLoadingAccessibilityFeatures.value = true;
    try {
      final features = await _getAccessibilityFeaturesUseCase.execute();
      _accessibilityFeatures.value = features;
    } catch (e) {
      Log.error('Error loading accessibility features: $e');
    } finally {
      _isLoadingAccessibilityFeatures.value = false;
    }
  }

  // Sort By
  void updateSortBy(SortBy sortBy) {
    _filterOptions.value = _filterOptions.value.copyWith(sortBy: sortBy);
  }

  // Price Range
  void updatePriceRange(double minPrice, double maxPrice) {
    _filterOptions.value = _filterOptions.value.copyWith(
      minPrice: minPrice,
      maxPrice: maxPrice,
    );
  }

  // Space Types
  void toggleSpaceType(SpaceType spaceType) {
    final currentSpaceTypes = Set<SpaceType>.from(_filterOptions.value.spaceTypes);
    if (currentSpaceTypes.contains(spaceType)) {
      currentSpaceTypes.remove(spaceType);
    } else {
      currentSpaceTypes.add(spaceType);
    }
    _filterOptions.value = _filterOptions.value.copyWith(spaceTypes: currentSpaceTypes);
  }

  bool isSpaceTypeSelected(SpaceType spaceType) {
    return _filterOptions.value.spaceTypes.contains(spaceType);
  }

  // Parking Types
  void toggleParkingType(ParkingType parkingType) {
    final currentParkingTypes = Set<ParkingType>.from(_filterOptions.value.parkingTypes);
    if (currentParkingTypes.contains(parkingType)) {
      currentParkingTypes.remove(parkingType);
    } else {
      currentParkingTypes.add(parkingType);
    }
    _filterOptions.value = _filterOptions.value.copyWith(parkingTypes: currentParkingTypes);
  }

  bool isParkingTypeSelected(ParkingType parkingType) {
    return _filterOptions.value.parkingTypes.contains(parkingType);
  }

  // Amenities
  void toggleAmenity(String amenityName) {
    final currentAmenityNames = Set<String>.from(_filterOptions.value.amenityNames);
    if (currentAmenityNames.contains(amenityName)) {
      currentAmenityNames.remove(amenityName);
    } else {
      currentAmenityNames.add(amenityName);
    }
    _filterOptions.value = _filterOptions.value.copyWith(amenityNames: currentAmenityNames);
  }

  bool isAmenitySelected(String amenityName) {
    return _filterOptions.value.amenityNames.contains(amenityName);
  }

  // Accessibility Features
  void toggleAccessibilityFeature(String featureName) {
    final currentFeatureNames = Set<String>.from(_filterOptions.value.accessibilityFeatureNames);
    if (currentFeatureNames.contains(featureName)) {
      currentFeatureNames.remove(featureName);
    } else {
      currentFeatureNames.add(featureName);
    }
    _filterOptions.value = _filterOptions.value.copyWith(accessibilityFeatureNames: currentFeatureNames);
  }

  bool isAccessibilityFeatureSelected(String featureName) {
    return _filterOptions.value.accessibilityFeatureNames.contains(featureName);
  }

  // 24/7 Available
  void toggle24x7Available(bool isAvailable) {
    _filterOptions.value = _filterOptions.value.copyWith(isAvailable24x7: isAvailable);
  }

  // Reset filters
  void resetFilters() {
    _filterOptions.value = FilterOptions.empty;
  }

  // Apply filters (returns current filter options)
  FilterOptions applyFilters() {
    return _filterOptions.value;
  }

  // Initialize with existing filters (for when opening filter screen)
  void initializeFilters(FilterOptions options) {
    _filterOptions.value = options;
  }
}
