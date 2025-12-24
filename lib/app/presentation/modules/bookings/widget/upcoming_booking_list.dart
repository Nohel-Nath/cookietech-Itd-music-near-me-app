  
import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/booking.dart';
import 'package:music_near_me/app/domain/use_case/get_listing_use_case.dart';
import 'package:music_near_me/app/presentation/modules/bookings/view_model/bookings_view_model.dart';
import 'package:music_near_me/app/presentation/modules/bookings/widget/booking_card.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/routes/app_routes.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/presentation/shared/widget/paging_scroll_view.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:io';

class UpcomingBookingList extends StatefulWidget {
  final BookingsViewModel viewModel;

  const UpcomingBookingList({super.key, required this.viewModel});

  @override
  State<UpcomingBookingList> createState() => _UpcomingBookingListState();
}

class _UpcomingBookingListState extends ScreenState<UpcomingBookingList> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initialize();
    });
  }

  void _initialize() async {
    widget.viewModel.upcomingBookingsCommand.execute(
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
  Widget build(BuildContext context) {
    return PagingScrollView(
      pagingState: widget.viewModel.upcomingBookingsCommand,
      onLoadNextPage:
          () => widget.viewModel.upcomingBookingsCommand.executeNext(),
      onRefresh: () async {
        widget.viewModel.upcomingBookingsCommand.refresh(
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
      emptyWidget: _buildEmptyState(),
      scrollableBuilder: (context) {
        return StateBuilder(
          state: widget.viewModel.upcomingBookingsCommand,
          builder: (context, bookings, _) {
            return ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.all(dimen_16.w),
              itemCount: bookings.length,
              separatorBuilder: (context, index) => SizedBox(height: 16.h),
              itemBuilder: (context, index) {
                final booking = bookings[index];
                return BookingCard(
                  booking: booking,
                  index: index,
                  currentUserId: widget.viewModel.profile?.id,
                );
              },
            );
          },
        );
      },
    );
  }

  Future<void> _navigateToLocation(Booking booking) async {
    try {
      // Show loading indicator
      showLoading(lottieAsset: AppAssets.jsonParkSightLoader);

      // Get listing details using the listing ID from booking
      final getListingUseCase = inject<GetListingUseCase>();
      final listing = await getListingUseCase.execute(booking.listingId);

      hideLoading();

      // Get the listing location coordinates
      final latitude = listing.latitude;
      final longitude = listing.longitude;

      // Create map URLs for different platforms
      Uri mapUrl;

      if (Platform.isIOS) {
        // Apple Maps URL for iOS
        mapUrl = Uri.parse('maps:?daddr=$latitude,$longitude&dirflg=d');

        // Fallback to Google Maps if Apple Maps is not available
        if (!await canLaunchUrl(mapUrl)) {
          mapUrl = Uri.parse(
            'https://maps.google.com/maps?daddr=$latitude,$longitude&dirflg=d',
          );
        }
      } else {
        // Google Maps URL for Android
        mapUrl = Uri.parse('google.navigation:q=$latitude,$longitude&mode=d');

        // Fallback to web Google Maps if Google Maps app is not available
        if (!await canLaunchUrl(mapUrl)) {
          mapUrl = Uri.parse(
            'https://maps.google.com/maps?daddr=$latitude,$longitude&dirflg=d',
          );
        }
      }

      // Launch the map application
      if (await canLaunchUrl(mapUrl)) {
        await launchUrl(mapUrl, mode: LaunchMode.externalApplication);
      } else {
        // Show error if no map app is available
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('No map application available'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      // Handle any errors
      hideLoading();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to open navigation: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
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
              child: Icon(
                Icons.calendar_today_outlined,
                size: 48.sp,
                color: context.color.primary,
              ),
            ),
            SizedBox(height: 24.h),
            Text(
              'No upcoming bookings',
              style: context.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: context.color.onSurface,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              'When you book a parking spot, your upcoming reservations will appear here',
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.color.onSurfaceVariant,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 32.h),
            ElevatedButton.icon(
              onPressed: () {
                // Navigate to explore/search screen
                context.pushNamed(AppRoutes.explore.name);
              },
              icon: Icon(Icons.search, size: 20.sp),
              label: const Text('Find Parking'),
              style: ElevatedButton.styleFrom(
                backgroundColor: context.color.primary,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 16.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
                elevation: 0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
