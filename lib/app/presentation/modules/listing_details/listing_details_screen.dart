import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/domain/model/parking_type.dart';
import 'package:music_near_me/app/presentation/modules/listing_details/view_model/listing_review_view_model.dart';
import 'package:music_near_me/app/presentation/shared/widget/index.dart';
import 'package:music_near_me/app/presentation/shared/widget/primary_button.dart';
import 'package:music_near_me/app/presentation/shared/widget/review_tab.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/routes/app_routes.dart';
import 'package:music_near_me/app/utlis/file_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ListingDetailsScreen extends StatefulWidget {
  final Listing listing;

  const ListingDetailsScreen({super.key, required this.listing});

  @override
  State<ListingDetailsScreen> createState() => _ListingDetailsScreenState();
}

class _ListingDetailsScreenState extends ScreenState<ListingDetailsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late final ListingReviewViewModel _reviewViewModel = factoryViewModel(
    () => ListingReviewViewModel(),
  );

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    // _initializeReviews();
  }

  // void _initializeReviews() async {
  //   // Small delay to ensure proper initialization
  //   await Future<void>.delayed(const Duration(milliseconds: 300));
  //
  //   _reviewViewModel.setParameters(widget.listing.id);
  //   _reviewViewModel.loadReviewsCommand.execute(
  //     onLoading: (isLoading) {
  //       if (isLoading) {
  //         showLoading(lottieAsset: AppAssets.jsonParkSightLoader);
  //       }
  //     },
  //     onError: onError,
  //     onSuccess: (reviews) {
  //       hideLoading();
  //     },
  //   );
  // }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _onEditPressed() {
    // Map listing parking type string to ParkingType enum
    final parkingType = _getParkingTypeFromString(widget.listing.parkingType);

    // Navigate to edit listing screen with both parkingType and listing
    context.pushNamed(
      AppRoutes.addParking.name,
      extra: {'parkingType': parkingType, 'listing': widget.listing},
    );
  }

  ParkingType _getParkingTypeFromString(String parkingTypeString) {
    switch (parkingTypeString.toLowerCase()) {
      case 'driveway':
        return ParkingType.driveway;
      case 'garage':
        return ParkingType.garage;
      case 'lot':
        return ParkingType.lot;
      case 'covered':
        return ParkingType.covered;
      case 'uncovered':
      default:
        return ParkingType.uncovered;
    }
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
          address: _buildListingAddress(),
        ),
        tabBar: CupertinoTabBar(
          controller: _tabController,
          tabs: const ['About', 'Gallery', 'Review'],
          borderRadius: 30.r, // Perfect capsule shape
          showShadow: true,
        ),
        tabViews: [
          DetailsAboutTab(listing: widget.listing),

          DetailsGalleryTab(images: widget.listing.images, useFileutlis: true),

          DetailsGalleryTab(images: widget.listing.images, useFileUtils: true),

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
        bottomSection: _buildEditButton(),
      ),
    );
  }

  Widget _buildEditButton() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: SizedBox(
          width: double.infinity,
          child: PrimaryButton(
            text: 'Edit Listing',
            onPressed: _onEditPressed,
            padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 24.w),
            borderRadius: 100,
          ),
        ),
      ),
    );
  }

  String _buildListingAddress() {
    final parts = <String>[];
    if (widget.listing.addressLine1.isNotEmpty) {
      parts.add(widget.listing.addressLine1);
    }
    if (widget.listing.city.isNotEmpty) parts.add(widget.listing.city);
    if (widget.listing.state.isNotEmpty) parts.add(widget.listing.state);
    if (widget.listing.postalCode.isNotEmpty) {
      parts.add(widget.listing.postalCode);
    }

    return parts.isEmpty ? 'Location not specified' : parts.join(', ');
  }
}
