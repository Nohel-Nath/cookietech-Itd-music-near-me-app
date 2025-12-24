
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/amenity.dart';
import 'package:music_near_me/app/domain/model/accessibility_feature.dart';
import 'package:music_near_me/app/domain/use_case/get_amenities_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_accessibility_features_use_case.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/view_model/step_flow_mixin.dart';
import 'package:music_near_me/app/utlis/log.dart';


  


class ListingFacilitiesViewModel extends ViewModel with StepFlowMixin {
  late final GetAmenitiesUseCase _getAmenitiesUseCase = inject<GetAmenitiesUseCase>();
  late final GetAccessibilityFeaturesUseCase _getAccessibilityFeaturesUseCase = inject<GetAccessibilityFeaturesUseCase>();

  // Command state for loading amenities
  late final List<Amenity> _amenities = [];

  // Command state for loading accessibility features
  late final List<AccessibilityFeature> _accessibilityFeatures = [];

  // Store selected amenities
  late final MutableSetState<String> _selectedAmenityIds = createMutableSetState(initialValue: {});

  // Store selected accessibility features
  late final MutableSetState<String> _selectedAccessibilityFeatureIds = createMutableSetState(initialValue: {});

  DataState<Set<String>> get selectedAmenityIds => _selectedAmenityIds;
  DataState<Set<String>> get selectedAccessibilityFeatureIds => _selectedAccessibilityFeatureIds;

  // Computed property for available amenities
  List<Amenity> get amenities => _amenities;

  // Computed property for available accessibility features
  List<AccessibilityFeature> get accessibilityFeatures => _accessibilityFeatures;

  // Check if any amenity is selected
  bool get hasSelectedAmenities {
    return _selectedAmenityIds.value.isNotEmpty;
  }

  // Check if any accessibility feature is selected
  bool get hasSelectedAccessibilityFeatures {
    return _selectedAccessibilityFeatureIds.value.isNotEmpty;
  }

  @override
  void onInit() {
    _loadAmenities();
    _loadAccessibilityFeatures();
    super.onInit();
  }

  Future<void> _loadAmenities() async {
    try {
      final value = await _getAmenitiesUseCase.execute();
      _amenities.clear();
      _amenities.addAll(value);
      
      // UI will update automatically when data changes
      
      // If we have pre-populated amenity IDs, check if they exist in the API response
      if (_prePopulatedAmenityIds.isNotEmpty) {
        _handlePrePopulatedAmenities();
      }
    } catch (e) {
      Log.error('Error loading amenities: $e');
    }
  }

  Future<void> _loadAccessibilityFeatures() async {
    try {
      final value = await _getAccessibilityFeaturesUseCase.execute();
      _accessibilityFeatures.clear();
      _accessibilityFeatures.addAll(value);
      
      // UI will update automatically when data changes
      
      // If we have pre-populated accessibility feature IDs, check if they exist in the API response
      if (_prePopulatedAccessibilityFeatureIds.isNotEmpty) {
        _handlePrePopulatedAccessibilityFeatures();
      }
    } catch (e) {
      Log.error('Error loading accessibility features: $e');
    }
  }

  // Store pre-populated amenity IDs for when API data arrives
  final Set<String> _prePopulatedAmenityIds = {};

  // Store pre-populated accessibility feature IDs for when API data arrives
  final Set<String> _prePopulatedAccessibilityFeatureIds = {};

  // Set pre-populated amenity IDs (called from edit mode)
  void setPrePopulatedAmenityIds(List<String> amenityIds) {
    _prePopulatedAmenityIds.clear();
    _prePopulatedAmenityIds.addAll(amenityIds);
    
    // If amenities are already loaded, handle them immediately
    if (_amenities.isNotEmpty) {
      _handlePrePopulatedAmenities();
    }
  }

  // Set pre-populated accessibility feature IDs (called from edit mode)
  void setPrePopulatedAccessibilityFeatureIds(List<String> accessibilityFeatureIds) {
    _prePopulatedAccessibilityFeatureIds.clear();
    _prePopulatedAccessibilityFeatureIds.addAll(accessibilityFeatureIds);
    
    // If accessibility features are already loaded, handle them immediately
    if (_accessibilityFeatures.isNotEmpty) {
      _handlePrePopulatedAccessibilityFeatures();
    }
  }

  // Handle pre-populated amenities when API data is available
  void _handlePrePopulatedAmenities() {
    for (final amenityId in _prePopulatedAmenityIds) {
      // Check if the amenity exists in the API response
      if (_amenities.any((amenity) => amenity.id == amenityId)) {
        _selectedAmenityIds.add(amenityId);
      }
      // If not found, discard it (don't add to selection)
    }
    // Clear the pre-populated IDs after handling
    _prePopulatedAmenityIds.clear();
  }

  // Handle pre-populated accessibility features when API data is available
  void _handlePrePopulatedAccessibilityFeatures() {
    for (final accessibilityFeatureId in _prePopulatedAccessibilityFeatureIds) {
      // Check if the accessibility feature exists in the API response
      if (_accessibilityFeatures.any((feature) => feature.id == accessibilityFeatureId)) {
        _selectedAccessibilityFeatureIds.add(accessibilityFeatureId);
      }
      // If not found, discard it (don't add to selection)
    }
    // Clear the pre-populated IDs after handling
    _prePopulatedAccessibilityFeatureIds.clear();
  }

  void toggleAmenitySelection(String amenityId) {
    // final currentSelection = Set<String>.from(_selectedAmenityIds.value);
    if (_selectedAmenityIds.value.contains(amenityId)) {
      _selectedAmenityIds.remove(amenityId);
    } else {
      _selectedAmenityIds.add(amenityId);
    }
  }

  bool isAmenitySelected(String amenityId) {
    return _selectedAmenityIds.value.contains(amenityId);
  }

  List<String> get selectedAmenities {
    return selectedAmenityIds.value.toList();
  }

  void toggleAccessibilityFeatureSelection(String accessibilityFeatureId) {
    if (_selectedAccessibilityFeatureIds.value.contains(accessibilityFeatureId)) {
      _selectedAccessibilityFeatureIds.remove(accessibilityFeatureId);
    } else {
      _selectedAccessibilityFeatureIds.add(accessibilityFeatureId);
    }
  }

  bool isAccessibilityFeatureSelected(String accessibilityFeatureId) {
    return _selectedAccessibilityFeatureIds.value.contains(accessibilityFeatureId);
  }

  List<String> get selectedAccessibilityFeatures {
    return selectedAccessibilityFeatureIds.value.toList();
  }
}
