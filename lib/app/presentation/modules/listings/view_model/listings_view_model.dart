import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/domain/use_case/host_listings_use_case.dart';

class ListingsViewModel extends ViewModel {
  late final HostListingsUseCase _hostListingsUseCase = inject<HostListingsUseCase>();

  // Pagination state for listings
  late final PagingCommandState<Listing> listingsPagingState = createPagingCommandState<Listing>(
    pageLoader: _loadListingsPage,
    config: const PagingConfig(
      pageSize: 4,
      initialPage: 1,
      loadMoreThreshold: 0.85, // More conservative - load when 85% scrolled
      debounceMilliseconds: 800, // Longer debounce to prevent rapid triggers
    ),
  );

  // Search functionality
  String _searchQuery = '';
  late final MutableState<List<Listing>> _filteredListingsState = createMutableState<List<Listing>>(
    initialValue: <Listing>[],
  );

  String get searchQuery => _searchQuery;

  // Reactive filtered listings state
  MutableState<List<Listing>> get filteredListingsState => _filteredListingsState;

  List<Listing> get filteredListings =>
      _searchQuery.isEmpty ? listingsPagingState.value : _filteredListingsState.value;

  /// Load a page of listings
  Future<List<Listing>> _loadListingsPage(PagingParams params) async {
    final hostListingsParams = HostListingsParams(page: params.page, size: params.size);
    return await _hostListingsUseCase.execute(hostListingsParams);
  }

  /// Search through listings
  void searchListings(String query) {
    _searchQuery = query.toLowerCase().trim();

    if (_searchQuery.isEmpty) {
      _filteredListingsState.value = <Listing>[];
    } else {
      _filteredListingsState.value =
          listingsPagingState.value.where((listing) {
            return listing.title.toLowerCase().contains(_searchQuery) ||
                listing.description.toLowerCase().contains(_searchQuery) ||
                listing.city.toLowerCase().contains(_searchQuery) ||
                listing.state.toLowerCase().contains(_searchQuery) ||
                listing.country.toLowerCase().contains(_searchQuery);
          }).toList();
    }
  }

  /// Clear search and show all listings
  void clearSearch() {
    _searchQuery = '';
    _filteredListingsState.value = <Listing>[];
  }

  /// Get all listings (for backward compatibility)
  List<Listing> get allListings => filteredListings;
}
