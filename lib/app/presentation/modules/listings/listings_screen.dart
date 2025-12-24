import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/domain/model/parking_type.dart';
import 'package:music_near_me/app/presentation/modules/listings/view_model/listings_view_model.dart';
import 'package:music_near_me/app/presentation/modules/parking_type_selection/parking_type_selection_screen.dart';
import 'package:music_near_me/app/presentation/shared/widget/listing_item_card.dart';
import 'package:music_near_me/app/presentation/shared/widget/paging_scroll_view.dart';
import 'package:music_near_me/app/presentation/shared/widget/search_text_field.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/routes/app_routes.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/utlis/route_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class ListingsScreen extends StatefulWidget {
  const ListingsScreen({super.key});

  @override
  State<ListingsScreen> createState() => _ListingsScreenState();
}

class _ListingsScreenState extends ScreenState<ListingsScreen> {
  late final viewModel = factoryViewModel(() => ListingsViewModel());
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    _initialize();
    super.initState();
  }

  void _initialize() async {
    // 300 ms
    await Future<void>.delayed(const Duration(milliseconds: 300));

    viewModel.listingsPagingState.execute(
      onLoading: (isLoading) {
        if (isLoading) {
          showLoading(lottieAsset: AppAssets.jsonParkSightLoader);
        }
      },
      onError: onError,
      onSuccess: (listings) {
        hideLoading();
      },
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildSearchSection(context),
            Expanded(
              child: PagingScrollView<Listing>(
                pagingState: viewModel.listingsPagingState,
                onLoadNextPage: () =>
                    viewModel.listingsPagingState.executeNext(),
                onRefresh: () async {
                  viewModel.clearSearch();
                  viewModel.listingsPagingState.refresh(
                    onLoading: (isLoading) {
                      if (isLoading) {
                        showLoading(lottieAsset: AppAssets.jsonParkSightLoader);
                      }
                    },
                    onError: onError,
                    onSuccess: (listings) {
                      hideLoading();
                    },
                  );
                },
                scrollableBuilder: (context) {
                  return StateBuilder(
                    state: viewModel.filteredListingsState,
                    builder: (context, states, _) {
                      final filteredListings = viewModel.filteredListings;
                      return ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.symmetric(horizontal: dimen_16.w),
                        itemCount: filteredListings.length,
                        separatorBuilder: (context, index) =>
                            SizedBox(height: dimen_16.h),
                        itemBuilder: (context, index) {
                          final listing = filteredListings[index];
                          return GestureDetector(
                            onTap: () {
                              context.pushNamed(
                                AppRoutes.listingDetails.name,
                                extra: listing,
                              );
                            },
                            child: ListingItemCard(listing: listing),
                          );
                        },
                      );
                    },
                  );
                },
                emptyWidget: _buildEmptyState(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchSection(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(dimen_16.w),
      child: Row(
        children: [
          Expanded(
            child: SearchTextField(
              controller: _searchController,
              hintText: 'Search Listings',
              onChanged: (value) {
                viewModel.searchListings(value);
              },
            ),
          ),
          SizedBox(width: dimen_12.w),
          _buildAddListingButton(context),
        ],
      ),
    );
  }

  Widget _buildAddListingButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _showParkingTypeSelectionBottomSheet();
      },
      child: Container(
        width: dimen_40.w,
        height: dimen_40.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(dimen_24.r),
          border: Border.all(color: context.color.outline, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(Icons.add, color: context.color.primary, size: dimen_24.sp),
      ),
    );
  }

  void _showParkingTypeSelectionBottomSheet() {
    context.pushModalBottomSheet(
      routeName: AppRoutes.parkingTypeSelection.name,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return ParkingTypeSelectionScreen(
          onParkingTypeSelected: (parkingType) {
            context.pop();
            _navigateToAddListingScreen(parkingType);
          },
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120.w,
              height: 120.h,
              decoration: BoxDecoration(
                color: context.color.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(60.r),
              ),
              child: viewModel.searchQuery.isNotEmpty
                  ? Icon(
                      Icons.search_off,
                      size: 48.sp,
                      color: context.color.primary,
                    )
                  : Center(
                      child: SvgPicture.asset(
                        AppAssets.icParking,
                        width: 50.w,
                        height: 50.h,
                        fit: BoxFit.contain,
                        colorFilter: ColorFilter.mode(
                          context.color.primary,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
            ),
            SizedBox(height: 24.h),
            Text(
              viewModel.searchQuery.isNotEmpty
                  ? 'No listings found'
                  : 'No listings yet',
              style: context.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: context.color.onSurface,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              viewModel.searchQuery.isNotEmpty
                  ? 'Try adjusting your search criteria or check your spelling'
                  : 'Add your first parking listing to start earning from your space',
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.color.onSurfaceVariant,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 32.h),
            if (viewModel.searchQuery.isNotEmpty) ...[
              OutlinedButton.icon(
                onPressed: () {
                  _searchController.clear();
                  viewModel.clearSearch();
                },
                icon: Icon(Icons.clear, size: 18.sp),
                label: const Text('Clear Search'),
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: 24.w,
                    vertical: 12.h,
                  ),
                  side: BorderSide(color: context.color.primary),
                  foregroundColor: context.color.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
              ),
            ] else ...[
              ElevatedButton.icon(
                onPressed: () {
                  _showParkingTypeSelectionBottomSheet();
                },
                icon: Icon(Icons.add, size: 20.sp),
                label: const Text('Add Listing'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.color.primary,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(
                    horizontal: 32.w,
                    vertical: 16.h,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  elevation: 0,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _navigateToAddListingScreen(ParkingType parkingType) async {
    final res = await context.pushNamed(
      AppRoutes.addParking.name,
      extra: parkingType,
    );

    if (res is bool && res) {
      viewModel.listingsPagingState.refresh(
        onLoading: (isLoading) {
          if (isLoading) {
            showLoading(lottieAsset: AppAssets.jsonParkSightLoader);
          } else {
            hideLoading();
          }
        },
        onError: onError,
        onSuccess: (listings) {
          hideLoading();
        },
      );
    }
  }
}
