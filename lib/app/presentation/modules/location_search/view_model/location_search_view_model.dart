import 'dart:async';
  
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/entities/place_entity.dart';
import 'package:music_near_me/app/domain/use_case/search_places_use_case.dart';
import 'package:music_near_me/app/utlis/de_bouncer.dart';

class LocationSearchViewModel extends ViewModel {
  late final SearchPlacesUseCase _searchPlacesUseCase =
      inject<SearchPlacesUseCase>();

  late final CommandState<List<PlaceEntity>> searchPlaceCommand =
      createCommandState();

  late final List<PlaceEntity> _searchResults = [];

  List<PlaceEntity> get searchResults => _searchResults;

  final _searchDebouncer = Debouncer(milliseconds: 300);

  void onSearchQueryChanged(String query) {
    if (query.isEmpty) {
      // searchResults.clear();
      return;
    }
    _searchDebouncer.run(() => _searchPlaces(query));
  }




  Future<void> _searchPlaces(String query) async {
    await searchPlaceCommand.executeExact(
      action: () async {
        final places = await _searchPlacesUseCase.call(query);

        if (places.isNotEmpty) {
          _searchResults.clear();
          _searchResults.addAll(places);
        }
        return _searchResults;
      },
    );
  }

  @override
  void dispose() {
    _searchDebouncer.dispose();
    super.dispose();
  }
}
