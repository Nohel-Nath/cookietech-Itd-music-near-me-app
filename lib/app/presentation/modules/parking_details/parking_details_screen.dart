import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/domain/model/booking_data.dart';
import 'package:music_near_me/app/domain/model/calculate_price.dart';
import 'package:music_near_me/app/presentation/modules/booking/booking_bottom_sheet.dart';
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/presentation/modules/listing_details/view_model/listing_review_view_model.dart';
import 'package:music_near_me/app/presentation/modules/parking_details/view_model/parking_view_model.dart';
import 'package:music_near_me/app/presentation/modules/parking_details/widget/parking_booking_section.dart';
import 'package:music_near_me/app/presentation/modules/parking_details/widgets/pricing_breakdown_bottom_sheet.dart';
import 'package:music_near_me/app/presentation/modules/parking_details/widgets/all_pricing_bottom_sheet.dart';
import 'package:music_near_me/app/presentation/shared/widget/index.dart';
import 'package:music_near_me/app/presentation/shared/widget/review_tab.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/routes/app_routes.dart';
import 'package:music_near_me/app/utlis/file_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ParkingDetailsScreen extends StatefulWidget {
  final Listing listing;

  const ParkingDetailsScreen({super.key, required this.listing});

  @override
  State<ParkingDetailsScreen> createState() => _ParkingDetailsScreenState();
}

class _ParkingDetailsScreenState extends ScreenState<ParkingDetailsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  late final ParkingViewModel _parkingViewModel = factoryViewModel(
    () => ParkingViewModel(listing: widget.listing),
  );

  late final ListingReviewViewModel _reviewViewModel = factoryViewModel(
    () => ListingReviewViewModel(),
  );

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DetailsScreenLayout(
        header: DetailsHeader(
          images: widget.listing.images
              .map((image) => Fileutlis.getNetworkImagePath(image))
              .toList(),
        ),
        basicInfo: DetailsBasicInfo(
          category: widget.listing.parkingType,
          rating: widget.listing.rating,
          reviewCount: widget.listing.reviewCount,
          title: widget.listing.title,
          address: widget.listing.getFormattedAddress(),
        ),
        tabBar: CupertinoTabBar(
          controller: _tabController,
          tabs: const ['About', 'Gallery', 'Review'],
          borderRadius: 30.r, // Perfect capsule shape
          showShadow: true,
        ),
        tabViews: [
          StateBuilder(
            state: _parkingViewModel.getHostProfileCommand,
            builder: (context, hostProfile, _) {
              return DetailsAboutTab(
                listing: widget.listing,
                isHostProfileLoading:
                    _parkingViewModel.getHostProfileCommand.isLoading,
                hostProfile: hostProfile,
                hasHostProfileError:
                    _parkingViewModel.getHostProfileCommand.error != null,
                hideCallAction:
                    true, // Hide call action in parking details screen
              );
            },
          ),
          DetailsGalleryTab(
            images: widget.listing.images
                .map((image) => Fileutlis.getNetworkImagePath(image))
                .toList(),
            useFileutlis: false,
          ),
          ReviewTab(
            viewModel: _reviewViewModel,
            onnRefresh: () async {
              //delay 3 ms
              await Future<void>.delayed(const Duration(milliseconds: 300));
              _reviewViewModel.loadReviews(
                listingId: widget.listing.id,
                onLoading: (isLoading) {
                  if (isLoading) {
                    showLoading(lottieAsset: AppAssets.jsonParkSightLoader);
                  }
                },
                onError: onError,
                onSuccess: () {
                  hideLoading();
                },
              );
            },
          ),
        ],
        tabController: _tabController,
        bottomSection: MultiStateBuilder(
          states: [
            _parkingViewModel.calculatePriceCommand,
            _parkingViewModel.selectedBookingDate,
          ],
          builder: (_, state, _) {
            final CalculatePrice? calculatedPrice =
                _parkingViewModel.calculatePriceCommand.value;
            final selectedBookingDate =
                _parkingViewModel.selectedBookingDate.value;
            return ParkingBookingSection(
              listing: widget.listing,
              isLoadingPrice: _parkingViewModel.calculatePriceCommand.isLoading,
              updatedPrice: calculatedPrice?.totalAmount,
              hasSelectedBooking: selectedBookingDate != null,
              selectedDateRange: selectedBookingDate?.formattedDateRange,
              onBookPressed: () async {
                final result = await BookingBottomSheet.show(
                  context,
                  widget.listing,
                  initialBookingDate: selectedBookingDate,
                );
                if (result != null) {
                  _parkingViewModel.onBookingSelection(result);
                }
              },
              onContinuePressed: () {
                context.pushNamed(
                  AppRoutes.selectVehicle.name,
                  extra: BookingData(
                    listing: widget.listing,
                    startDateTime: _parkingViewModel
                        .selectedBookingDate
                        .value!
                        .startDateTime,
                    endDateTime: _parkingViewModel
                        .selectedBookingDate
                        .value!
                        .endDateTime,
                    price: _parkingViewModel.calculatePriceCommand.value!,
                  ),
                );
              },
              onDateRangePressed: () async {
                final result = await BookingBottomSheet.show(
                  context,
                  widget.listing,
                  initialBookingDate: selectedBookingDate,
                );
                if (result != null) {
                  _parkingViewModel.onBookingSelection(result);
                }
              },
              onSeeAllPricing: () {
                AllPricingBottomSheet.show(context, widget.listing);
              },
              onSeeBreakDown: () {
                final calculatedPrice =
                    _parkingViewModel.calculatePriceCommand.value;
                if (calculatedPrice != null) {
                  PricingBreakdownBottomSheet.show(context, calculatedPrice);
                }
              },
            );
          },
        ),
      ),
    );
  }
}
