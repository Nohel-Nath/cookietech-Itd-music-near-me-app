import 'dart:async';

import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/result/result.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/entities/place_entity.dart';
import 'package:music_near_me/app/domain/use_case/search_places_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_place_use_case.dart';
import 'package:geolocator/geolocator.dart';
import 'package:music_near_me/app/utlis/de_bouncer.dart';

import 'package:music_near_me/app/presentation/modules/add_parking/view_model/step_flow_mixin.dart';

import 'package:geolocator/geolocator.dart';


class ListingLocationViewModel extends ViewModel with StepFlowMixin {
  late final SearchPlacesUseCase _searchPlacesUseCase = inject<SearchPlacesUseCase>();
  late final GetPlaceUseCase _getPlaceUseCase = inject<GetPlaceUseCase>();

  // Command for async search
  late final CommandState<List<PlaceEntity>> searchPlaceCommand =
      createCommandState<List<PlaceEntity>>();

  // Store results locally
  final List<PlaceEntity> _searchResults = [];

  List<PlaceEntity> get searchResults => _searchResults;

  // Track the current query to drive UI without setState
  late final MutableState<String> query = createMutableState<String>(initialValue: '');

  final Debouncer _searchDebouncer = Debouncer(milliseconds: 300);

  // Selected place state for validation
  late final MutableState<PlaceEntity?> _selectedPlace = createMutableState<PlaceEntity?>(
    initialValue: null,
  );

  PlaceEntity? get selectedPlace => _selectedPlace.value;

  MutableState<PlaceEntity?> get selectedPlaceState => _selectedPlace;

  // Validation
  bool get isValid => _selectedPlace.value != null;

  // Expose a command for selection actions (so UI can show loading if needed)
  late final CommandState<PlaceEntity?> selectPlaceCommand = createCommandState<PlaceEntity?>();

  void onSearchQueryChanged(String text) {
    query.value = text;
    if (text.isEmpty) {
      _searchResults.clear();
      return;
    }
    _searchDebouncer.run(() => _searchPlaces(text));
  }

  Future<void> _searchPlaces(String text) async {
    await searchPlaceCommand.executeExact(
      action: () async {
        final places = await _searchPlacesUseCase.call(text);
        _searchResults
          ..clear()
          ..addAll(places);
        return _searchResults;
      },
    );
  }

  // Select a place by placeId
  Future<Result<PlaceEntity?>?> selectPlaceById(String placeId) async {
    return selectPlaceCommand.executeExact(
      action: () async {
        final place = await _getPlaceUseCase.call(GetPlaceParam.byPlaceId(placeId));
        _selectedPlace.value = place;
        return place;
      },
    );
  }

  // Use current device location
  Future<Result<PlaceEntity?>?> selectCurrentLocation() async {
    final position = await _fetchCurrentLocation();
    if (position == null) return null;
    return selectPlaceCommand.executeExact(
      action: () async {
        final place = await _getPlaceUseCase.call(
          GetPlaceParam.byLatLng(position.latitude, position.longitude),
        );
        _selectedPlace.value = place;
        return place;
      },
    );
  }

  // Clear the selected place
  void clearSelectedPlace() {
    _selectedPlace.value = null;
    _searchResults.clear();
    query.value = '';
  }

  // Set a pre-populated location (for edit mode)
  void setPrePopulatedLocation(PlaceEntity place) {
    _selectedPlace.value = place;
    query.value = place.formattedAddress;
  }

  // Set a pre-populated location without updating search query (for edit mode display only)
  void setSelectedPlaceForDisplay(PlaceEntity place) {
    _selectedPlace.value = place;
    // Don't update query.value to avoid pre-populating search field
  }

  Future<Position?> _fetchCurrentLocation() async {
    try {
      Position? position = await Geolocator.getLastKnownPosition();
      position ??= await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 10,
          timeLimit: Duration(seconds: 10),
        ),
      );
      return position;
    } catch (_) {
      return null;
    }
  }

  @override
  void dispose() {
    _searchDebouncer.dispose();
    super.dispose();
  }
}
