  
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/ai_pricing_suggestion.dart';
import 'package:music_near_me/app/domain/model/listing_space.dart';
import 'package:music_near_me/app/domain/model/space_type.dart';
import 'package:music_near_me/app/domain/model/vehicle_type.dart';
import 'package:music_near_me/app/domain/use_case/get_vehicle_types_use_case.dart';
import 'package:music_near_me/app/domain/use_case/generate_ai_pricing_use_case.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/view_model/step_flow_mixin.dart';
import 'package:music_near_me/app/utlis/log.dart';

class ListingSpacesViewModel extends ViewModel with StepFlowMixin {
  late final GetVehicleTypesUseCase _getVehicleTypesUseCase = inject<GetVehicleTypesUseCase>();
  late final GenerateAiPricingUseCase _generateAiPricingUseCase = inject<GenerateAiPricingUseCase>();
  
  // Available vehicle types from API
  final MutableState<List<VehicleType>> _vehicleTypes = MutableState<List<VehicleType>>(initialValue: []);
  List<VehicleType> get vehicleTypes => _vehicleTypes.value;
  MutableState<List<VehicleType>> get vehicleTypesState => _vehicleTypes;
  
  // Listing space domain model as form state
  final MutableState<ListingSpace> _listingSpace = MutableState<ListingSpace>(
    initialValue: ListingSpace.empty(),
  );

  // ListingSpace get listingSpace => _listingSpace.value;

  MutableState<ListingSpace> get listingSpace => _listingSpace;
  
  // Convenient getters for UI
  SpaceType get selectedSpaceType => _listingSpace.value.spaceType;
  List<VehicleType> get selectedVehicleTypes {
    // Convert vehicle type IDs back to VehicleType objects for UI
    final selectedIds = _listingSpace.value.vehicleTypes.toSet();
    return _vehicleTypes.value.where((vt) => selectedIds.contains(vt.id)).toList();
  }
  int get capacity => _listingSpace.value.capacity;
  double get hourlyPrice => _listingSpace.value.hourlyPrice;
  double get dailyPrice => _listingSpace.value.dailyPrice;
  double get weeklyPrice => _listingSpace.value.weeklyPrice;
  double get monthlyPrice => _listingSpace.value.monthlyPrice;

  // Validation getters (delegated to domain model)
  bool get hasSelectedSpaceType => _listingSpace.value.hasSelectedSpaceType;
  bool get hasSelectedVehicleTypes => _listingSpace.value.hasSelectedVehicleTypes;
  bool get hasValidCapacity => _listingSpace.value.hasValidCapacity;
  bool get hasValidPricing => _listingSpace.value.hasValidPricing;
  bool get isValid => _listingSpace.value.isValid;

  // AI pricing generation state
  late final CommandState<AiPricingSuggestion> generateAiPricingCommand = createCommandState<AiPricingSuggestion>(
    action: () => _generateAiPricing(),
  );

  @override
  void onInit() {
    _initializeVehicleTypes();
    super.onInit();
  }

  void _initializeVehicleTypes() async {
    _getVehicleTypesUseCase
        .execute()
        .then((vehicleTypes) {
          // Remove any potential duplicates based on ID
          final Map<String, VehicleType> uniqueVehicleTypes = {};
          for (final vehicleType in vehicleTypes) {
            uniqueVehicleTypes[vehicleType.id] = vehicleType;
          }
          _vehicleTypes.value = uniqueVehicleTypes.values.toList();
          
          // If we have pre-populated vehicle type IDs, check if they exist in the API response
          if (_prePopulatedVehicleTypeIds.isNotEmpty) {
            _handlePrePopulatedVehicleTypes();
          }
        })
        .catchError((dynamic error, StackTrace? stackTrace) {
          Log.error(error);
        });
  }

  // Store pre-populated vehicle type IDs for when API data arrives
  final Set<String> _prePopulatedVehicleTypeIds = {};

  // Context information for AI pricing (set from parent)
  String? _locationContext;
  String? _addressLine2;
  String? _city;
  String? _state;
  String? _postalCode;
  String? _country;
  double? _latitude;
  double? _longitude;
  String? _neighborhoodType;
  String? _parkingType;
  List<String> _amenityIds = [];
  List<String> _accessibilityFeatureIds = [];
  List<String> _locationTags = [];
  int? _totalSpaces;
  bool? _is247;

  // Set pre-populated vehicle type IDs (called from edit mode)
  void setPrePopulatedVehicleTypeIds(List<String> vehicleTypeIds) {
    _prePopulatedVehicleTypeIds.clear();
    _prePopulatedVehicleTypeIds.addAll(vehicleTypeIds);
    
    // If vehicle types are already loaded, handle them immediately
    if (_vehicleTypes.value.isNotEmpty) {
      _handlePrePopulatedVehicleTypes();
    }
  }

  // Handle pre-populated vehicle types when API data is available
  void _handlePrePopulatedVehicleTypes() {
    for (final vehicleTypeId in _prePopulatedVehicleTypeIds) {
      // Check if the vehicle type exists in the API response
      if (_vehicleTypes.value.any((vt) => vt.id == vehicleTypeId)) {
        final vehicleType = _vehicleTypes.value.firstWhere((vt) => vt.id == vehicleTypeId);
        addVehicleType(vehicleType);
      }
      // If not found, discard it (don't add to selection)
    }
    // Clear the pre-populated IDs after handling
    _prePopulatedVehicleTypeIds.clear();
  }

  // Space Type selection
  void selectSpaceType(SpaceType spaceType) {
    _listingSpace.value = _listingSpace.value.copyWith(spaceType: spaceType);
    _updateListingSpace();
  }

  // Vehicle Types management
  void addVehicleType(VehicleType vehicleType) {
    final currentIds = _listingSpace.value.vehicleTypes.toSet();
    if (!currentIds.contains(vehicleType.id)) {
      final updatedVehicleTypeIds = [..._listingSpace.value.vehicleTypes, vehicleType.id];
      _listingSpace.value = _listingSpace.value.copyWith(vehicleTypes: updatedVehicleTypeIds);
      _updateListingSpace();
    }
  }

  void removeVehicleType(VehicleType vehicleType) {
    final updatedVehicleTypeIds = _listingSpace.value.vehicleTypes
        .where((id) => id != vehicleType.id)
        .toList();
    _listingSpace.value = _listingSpace.value.copyWith(vehicleTypes: updatedVehicleTypeIds);
    _updateListingSpace();
  }

  // Capacity management
  void updateCapacity(int capacity) {
    if (capacity > 0) {
      _listingSpace.value = _listingSpace.value.copyWith(capacity: capacity);
      _updateListingSpace();
    }
  }

  // Pricing methods
  void updateHourlyPrice(double price) {
    _listingSpace.value = _listingSpace.value.copyWith(hourlyPrice: price);
    _updateListingSpace();
  }

  void updateDailyPrice(double price) {
    _listingSpace.value = _listingSpace.value.copyWith(dailyPrice: price);
    _updateListingSpace();
  }

  void updateWeeklyPrice(double price) {
    _listingSpace.value = _listingSpace.value.copyWith(weeklyPrice: price);
    _updateListingSpace();
  }

  void updateMonthlyPrice(double price) {
    _listingSpace.value = _listingSpace.value.copyWith(monthlyPrice: price);
    _updateListingSpace();
  }

  // Set context information for AI pricing generation
  void setAiPricingContext({
    String? locationContext,
    String? addressLine2,
    String? city,
    String? state,
    String? postalCode,
    String? country,
    double? latitude,
    double? longitude,
    String? neighborhoodType,
    String? parkingType,
    List<String>? amenityIds,
    List<String>? accessibilityFeatureIds,
    List<String>? locationTags,
    int? totalSpaces,
    bool? is247,
  }) {
    _locationContext = locationContext;
    _addressLine2 = addressLine2;
    _city = city;
    _state = state;
    _postalCode = postalCode;
    _country = country;
    _latitude = latitude;
    _longitude = longitude;
    _neighborhoodType = neighborhoodType;
    _parkingType = parkingType;
    _amenityIds = amenityIds ?? [];
    _accessibilityFeatureIds = accessibilityFeatureIds ?? [];
    _locationTags = locationTags ?? [];
    _totalSpaces = totalSpaces;
    _is247 = is247;
  }


  Future<AiPricingSuggestion> _generateAiPricing() async {
    // Get selected vehicle type names
    final vehicleTypeNames = selectedVehicleTypes.map((vt) => vt.name).toList();

    // Determine demand level based on context (simplified logic)
    final demandLevel = _determineDemandLevel();

    final params = GenerateAiPricingParams(
      location: _locationContext!,
      addressLine2: _addressLine2 ?? '',
      city: _city!,
      state: _state!,
      postalCode: _postalCode ?? '',
      country: _country ?? 'US',
      latitude: _latitude ?? 0.0,
      longitude: _longitude ?? 0.0,
      neighborhoodType: _neighborhoodType ?? 'Mixed',
      spaceType: selectedSpaceType.value,
      parkingType: _parkingType ?? 'UNCOVERED',
      amenities: _amenityIds,
      accessibilityFeatures: _accessibilityFeatureIds,
      locationTags: _locationTags,
      allowedVehicleTypes: vehicleTypeNames,
      totalSpaces: _totalSpaces ?? capacity,
      is247: _is247 ?? false,
      demandLevel: demandLevel,
    );

    return await _generateAiPricingUseCase.execute(params);


  }

  String _determineDemandLevel() {
    // Simplified demand level determination
    // In a real app, this could be based on location tags, neighborhood type, etc.
    if (_locationTags.contains('Downtown') || _locationTags.contains('Airport')) {
      return 'High';
    } else if (_neighborhoodType == 'Commercial') {
      return 'Medium';
    } else {
      return 'Low';
    }
  }


  // Update the listing space model
  void _updateListingSpace() {
    // This will be used to update the parent AddParkingViewModel
    // For now, we just ensure the internal state is consistent
  }

  // Get current listing space (direct access to domain model)
  ListingSpace get currentListingSpace => _listingSpace.value;
}
