import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/core/services/permission_manager.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/presentation/modules/explore/model/explore_arg_model.dart';
import 'package:music_near_me/app/presentation/modules/explore/model/filter_options.dart';
import 'package:music_near_me/app/presentation/modules/explore/view_model/explore_filter_view_model.dart';
import 'package:music_near_me/app/presentation/modules/explore/view_model/explore_view_model.dart';
import 'package:music_near_me/app/presentation/modules/explore/widget/explore_filter.dart';
import 'package:music_near_me/app/presentation/modules/parking_details/parking_details_screen.dart';
import 'package:music_near_me/app/presentation/shared/widget/no_results_dialog.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart'
    show AppAssets;
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/routes/app_routes.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'package:music_near_me/app/utlis/route_ext.dart';

class ExploreScreen extends StatefulWidget {
  final ExploreArgModel? args;

  const ExploreScreen({super.key, this.args});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends ScreenState<ExploreScreen> {
  late final viewModel = factoryViewModel(
    () => ExploreViewModel(
      widget.args,
      onParkingMarkerTapped: _onParkingMarkerTapped,
    ),
  );
  late final _permissionManager = PermissionManager.instance;

  late final ExploreFilterViewModel exploreFilterViewModel = factoryViewModel(
    () => ExploreFilterViewModel(),
  );

  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() => setState(() {}));
    _checkPermissionAndCenterMap();
    _fetchListing();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _fetchListing() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));

    viewModel.searchListingsCommand.execute(
      onLoading: (isLoading) {
        if (isLoading) {
          showLoading(lottieAsset: AppAssets.jsonAiLoading);
        }
      },
      onError: onError,
      onSuccess: (listings) {
        hideLoading();
        _checkForEmptyResults();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(children: [_buildMap(), _buildSearchBar()]),
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: dimen_20.h),
        child: FloatingActionButton(
          shape: const CircleBorder(),
          backgroundColor: context.color.primary,
          onPressed: _checkPermissionAndCenterMap,
          child: const Icon(Icons.my_location, color: Colors.white),
        ),
      ),
    );
  }

  Future<void> _checkPermissionAndCenterMap() async {
    if (await _permissionManager.requestLocationPermission(context: context)) {
      await viewModel.centerOnLastKnownLocation();
    }
  }

  void _onParkingMarkerTapped(Listing listing) {
    // This is where you can handle the parking marker tap
    // For example, open a bottom sheet
    _showParkingBottomSheet(listing);
  }

  void _showParkingBottomSheet(Listing listing) {
    context.pushModalBottomSheet<void>(
      routeName: AppRoutes.parkingDetails.name,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 1.0,
        minChildSize: 1.0,
        maxChildSize: 1.0,
        builder: (context, scrollController) => Container(
          decoration: BoxDecoration(
            color: context.color.surface,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(0),
              topRight: Radius.circular(0),
            ),
          ),
          child: ParkingDetailsScreen(listing: listing),
        ),
      ),
    );
  }

  Widget _buildMap() {
    return StateBuilder(
      state: viewModel.markers,
      builder: (context, markers, child) {
        // Use user location if available, otherwise fallback to default
        final userLocation = viewModel.args?.userLocation;
        final initialPosition = userLocation != null
            ? CameraPosition(
                target: LatLng(
                  userLocation.lat ?? 40.7128,
                  userLocation.lng ?? -74.0060,
                ),
                zoom: 14,
              )
            : const CameraPosition(
                target: LatLng(40.7128, -74.0060), // New York City fallback
                zoom: 12,
              );

        return GoogleMap(
          mapType: MapType.normal,
          onMapCreated: viewModel.onMapCreated,
          initialCameraPosition: initialPosition,
          markers: markers,
        );
      },
    );
  }

  Widget _buildSearchBar() {
    return Positioned(
      top: 50.h,
      left: 16.w,
      right: 16.w,
      child: Row(
        children: [
          Container(
            width: 40.h,
            height: 40.h,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: context.color.primary.withValues(alpha: 0.1),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: context.color.primary.withValues(alpha: 0.25),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
                BoxShadow(
                  color: context.color.primary.withValues(alpha: 0.15),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: IconButton(
              icon: Icon(
                Icons.arrow_back,
                color: context.color.tertiary,
                size: 20.sp,
              ),
              onPressed: () => context.pop(),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(child: _buildCustomSearchField(context)),
          SizedBox(width: 12.w),
          GestureDetector(
            onTap: _onTapFilter,
            child: Container(
              width: 40.h,
              height: 40.h,
              decoration: BoxDecoration(
                color: context.color.primary,
                borderRadius: BorderRadius.circular(12.r),
                boxShadow: [
                  BoxShadow(
                    color: context.color.primary.withValues(alpha: 0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                  BoxShadow(
                    color: context.color.primary.withValues(alpha: 0.2),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Icon(Icons.tune, color: Colors.white, size: 20.sp),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomSearchField(BuildContext context) {
    return Container(
      height: 44.h,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22.r), // Fully rounded ends
        border: Border.all(
          color: context.color.primary.withValues(alpha: 0.1),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: context.color.primary.withValues(alpha: 0.25),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: context.color.primary.withValues(alpha: 0.15),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: TextFormField(
        controller: _searchController,
        onChanged: (value) {
          // Search only happens when search button is pressed
        },
        style: context.textTheme.bodyMedium?.copyWith(
          fontSize: 14.sp,
          color: context.color.onSurface,
        ),
        decoration: InputDecoration(
          hintText: 'Search Parking',
          hintStyle: context.textTheme.bodyMedium?.copyWith(
            fontSize: 14.sp,
            color: context.color.onSurfaceVariant.withValues(alpha: 0.6),
          ),
          suffixIcon: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_searchController.text.isNotEmpty)
                IconButton(
                  icon: Icon(
                    Icons.clear,
                    color: context.color.onSurfaceVariant,
                    size: 18.sp,
                  ),
                  onPressed: () {
                    _searchController.clear();
                    viewModel.search('');
                  },
                ),
              IconButton.filled(
                color: context.color.primary,
                icon: Icon(Icons.search, color: Colors.white, size: 20.sp),
                onPressed: () {
                  _performSearch();
                },
              ),
            ],
          ),
          filled: true,
          fillColor: Colors.transparent,
          contentPadding: EdgeInsets.only(
            left: 16.w,
            right: 60.w, // More space for icons on the right
            top: 12.h,
            bottom: 12.h,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(22.r),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(22.r),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(22.r),
            borderSide: BorderSide(
              color: context.color.primary.withValues(alpha: 0.3),
              width: 1.5,
            ),
          ),
        ),
      ),
    );
  }

  void _onTapFilter() async {
    context.pushDialog<FilterOptions>(
      routeName: AppRoutes.exploreFilter.name,
      isFullScreenDialog: true,
      builder: (context) => ExploreFilter(
        viewModel: exploreFilterViewModel,
        onResetFilters: _fetchListing,
        onApplyFilters: _onApplyFilters,
      ),
    );
  }

  void _onApplyFilters(FilterOptions filterOptions) {
    viewModel.applyFilters(
      filterOptions,
      onLoading: (isLoading) {
        if (isLoading) {
          showLoading(lottieAsset: AppAssets.jsonParkSightLoader);
        }
      },
      onError: onError,
      onSuccess: () {
        hideLoading();
        _checkForEmptyResults(isFromFilter: true);
      },
    );
  }

  void _checkForEmptyResults({
    bool isFromFilter = false,
    bool isFromSearch = false,
  }) {
    // Check if there are any markers (excluding current location marker)
    final parkingMarkers = viewModel.markers.value
        .where((marker) => marker.markerId.value != 'current_location')
        .toList();

    if (parkingMarkers.isEmpty) {
      // Show no results dialog
      final title = isFromFilter
          ? 'No Results Found'
          : isFromSearch
          ? 'No Search Results'
          : 'No Parking Available';
      final description = isFromFilter
          ? 'We couldn\'t find any parking spots matching your filters. Try adjusting your search criteria or explore other areas.'
          : isFromSearch
          ? 'We couldn\'t find any parking spots matching your search. Try different keywords or explore other areas.'
          : 'We couldn\'t find any parking spots in this area. Try searching in a different location or check back later.';

      showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (context) => NoResultsDialog(
          title: title,
          description: description,
          onGoHome: _goToHome,
          showCancelButton: false,
          // Hide cancel button
          showTryAnotherButton: isFromFilter || isFromSearch,
          // Show "Try Another" for filters and search
          onTryAnother: () => context.pop(), // Just close the dialog
        ),
      );
    }
  }

  void _goToHome() {
    // Navigate to home page
    context.pop();
  }

  Future<void> _performSearch() async {
    final searchQuery = _searchController.text.trim();

    // Show loading indicator
    showLoading(lottieAsset: AppAssets.jsonAiLoading);

    // Add delay for better UX
    await Future<void>.delayed(const Duration(milliseconds: 800));

    // Perform the search
    viewModel.search(searchQuery);

    // Hide loading after search is complete
    hideLoading();

    // Check for empty results after a short delay to allow markers to update
    _checkForEmptySearchResults();
  }

  void _checkForEmptySearchResults() {
    _checkForEmptyResults(isFromSearch: true);
  }
}
