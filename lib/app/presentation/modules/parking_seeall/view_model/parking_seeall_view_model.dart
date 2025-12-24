import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/search_query_param.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/entities/place_entity.dart';
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/domain/model/listing_category.dart';
import 'package:music_near_me/app/domain/use_case/search_listings_use_case.dart';
import 'package:music_near_me/app/utlis/de_bouncer.dart';

class ParkingSeeAllViewModel extends ViewModel {
  final PlaceEntity? _userLocation;

  ParkingSeeAllViewModel({
    required ListingCategory category,
    PlaceEntity? userLocation,
  }) : _userLocation = userLocation {
    _initializePagingState();
    _selectedCategory.value = category;
  }

  // Dependencies
  late final SearchListingsUseCase _searchListingsUseCase =
      inject<SearchListingsUseCase>();
  final Debouncer _searchDebouncer = Debouncer(milliseconds: 500);

  // States
  late final PagingCommandState<Listing> parkingsPagingState;
  late final MutableState<ListingCategory> _selectedCategory;
  late final MutableState<String> _searchQuery;
  late final MutableState<List<Listing>> _filteredParkings;

  // Getters
  ListingCategory get selectedCategory => _selectedCategory.value;

  String get searchQuery => _searchQuery.value;

  List<Listing> get filteredParkings => _filteredParkings.value;

  // State getters for UI
  MutableState<String> get searchQueryState => _searchQuery;

  MutableState<List<Listing>> get filteredParkingsState => _filteredParkings;

  void _initializePagingState() {
    // Initialize states
    _selectedCategory = createMutableState(
      initialValue: ListingCategory.nearby,
    );
    _searchQuery = createMutableState(initialValue: '');
    _filteredParkings = createMutableState<List<Listing>>(initialValue: []);

    parkingsPagingState = createPagingCommandState<Listing>(
      pageLoader: _loadParkingsPage,
    );

    // Listen to parking data changes and update filtered list
    parkingsPagingState.addListener(_updateFilteredParkings);
  }

  Future<List<Listing>> _loadParkingsPage(PagingParams params) async {
    try {
      // Create parameters based on selected category
      final searchParams = SearchListingsParams(
        page: params.page,
        size: params.size,
        sortBy: SearchQueryParam.sortByCreatedAt,
        sortOrder: SearchQueryParam.sortOrderDesc,
        latitude: _userLocation?.lat,
        longitude: _userLocation?.lng,
        category: selectedCategory,
      );

      final listings = await _searchListingsUseCase.execute(searchParams);

      // Sort based on category
      if (_selectedCategory.value == ListingCategory.nearby &&
          _userLocation != null) {
        // Sort by distance for nearby
        listings.sort((Listing a, Listing b) {
          final distanceA = _calculateDistance(a);
          final distanceB = _calculateDistance(b);
          return distanceA.compareTo(distanceB);
        });
      } else if (_selectedCategory.value == ListingCategory.popular) {
        // Sort by rating for popular
        listings.sort((Listing a, Listing b) => b.rating.compareTo(a.rating));
      }

      return listings;
    } catch (e) {
      rethrow;
    }
  }

  void _updateFilteredParkings() {
    final allParkings = parkingsPagingState.value;
    if (_searchQuery.value.isEmpty) {
      _filteredParkings.value = allParkings;
    } else {
      final query = _searchQuery.value.toLowerCase();
      _filteredParkings.value = allParkings.where((parking) {
        return parking.title.toLowerCase().contains(query) ||
            parking.getFormattedAddress().toLowerCase().contains(query) ||
            parking.parkingType.toLowerCase().contains(query);
      }).toList();
    }
  }

  double _calculateDistance(Listing listing) {
    if (_userLocation?.lat == null || _userLocation?.lng == null) {
      return double.infinity;
    }

    // Use the listing's built-in distance calculation
    final distanceString = listing.getDistanceFrom(
      _userLocation!.lat!,
      _userLocation.lng!,
    );

    // Extract numeric value from distance string (e.g., "2.5 Miles" -> 2.5)
    final regex = RegExp(r'(\d+\.?\d*)');
    final match = regex.firstMatch(distanceString);
    if (match != null) {
      return double.tryParse(match.group(1)!) ?? double.infinity;
    }

    return double.infinity;
  }

  // ListingCategory _getCategoryEnum() {
  //   switch (_selectedCategory.value) {
  //     case ParkingCategory.nearby:
  //       return ListingCategory.nearby;
  //     case ParkingCategory.popular:
  //       return ListingCategory.popular;
  //   }
  // }

  void searchParkings(String query) {
    _searchDebouncer.run(() {
      _searchQuery.value = query;
      _updateFilteredParkings();
    });
  }

  void clearSearch() {
    _searchQuery.value = '';
    _updateFilteredParkings();
  }

  @override
  void dispose() {
    _searchDebouncer.dispose();
    parkingsPagingState.removeListener(_updateFilteredParkings);
    super.dispose();
  }
}
