
import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/domain/model/listing_category.dart';
import 'package:music_near_me/app/presentation/modules/driver_home/view_model/driver_home_view_model.dart';
import 'package:music_near_me/app/presentation/modules/driver_home/view_model/booking_time_view_model.dart';
import 'package:music_near_me/app/presentation/modules/driver_home/widget/horizontal_booking_card.dart';
import 'package:music_near_me/app/presentation/modules/driver_home/widget/horizontal_booking_shimmer.dart';
import 'package:music_near_me/app/presentation/modules/driver_home/widget/empty_nearby_parking_view.dart';
import 'package:music_near_me/app/presentation/modules/driver_home/widget/empty_popular_parking_view.dart';
import 'package:music_near_me/app/presentation/modules/driver_home/widget/empty_upcoming_bookings_view.dart';
import 'package:music_near_me/app/presentation/modules/driver_home/widget/home_sliver_appbar.dart';
import 'package:music_near_me/app/presentation/modules/explore/model/explore_arg_model.dart';
import 'package:music_near_me/app/presentation/modules/location_search/location_search_screen.dart';
import 'package:music_near_me/app/presentation/modules/notification/view_model/unread_notification_view_model.dart';
import 'package:music_near_me/app/presentation/modules/parking_details/models/booking_date.dart';
import 'package:music_near_me/app/presentation/shared/widget/horizontal_parking_item_card.dart';
import 'package:music_near_me/app/presentation/shared/widget/horizontal_parking_item_shimmer.dart';
import 'package:music_near_me/app/presentation/shared/widget/vertical_parking_item_card.dart';
import 'package:music_near_me/app/presentation/shared/widget/vertical_parking_item_shimmer.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/routes/app_routes.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class DriverHomeScreen extends StatefulWidget {
  const DriverHomeScreen({super.key});

  @override
  State<DriverHomeScreen> createState() => _DriverHomeScreenState();
}

class _DriverHomeScreenState extends ScreenState<DriverHomeScreen> 
    with TickerProviderStateMixin {
  late final DriverHomeViewModel viewModel = factoryViewModel(
    () => DriverHomeViewModel(),
  );

  late final BookingTimeViewModel bookingTimeViewModel = factoryViewModel(
    () => BookingTimeViewModel(),
  );

  late final UnreadNotificationViewModel unreadNotificationViewModel =
      factoryViewModel(() => UnreadNotificationViewModel());

  // Animation controllers
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    
    // Initialize animation controllers
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    
    // Initialize animations
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOutCubic,
    ),);
    
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ),);
    
    // Start animations
    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  Future<void> _openBookingBottomSheet() async {
    final result = await context.pushNamed(AppRoutes.booking.name);

    if (result != null && result is BookingDate) {
      bookingTimeViewModel.updateBookingTimes(
        result.startDateTime,
        result.endDateTime,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
      headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
        return <Widget>[
          StateBuilder(
            state: viewModel.driverLocation,
            builder: (context, driverLocation, _) {
              return HomeSliverAppbar(
                driverLocation: driverLocation,
                bookingTimeViewModel: bookingTimeViewModel,
                unreadNotificationViewModel: unreadNotificationViewModel,
                onNotificationTap: () {
                  context.pushNamed(AppRoutes.notification.name);
                },
                onLocationTap: _openLocationSearchBottomSheet,
                onTimeSelectionTap: _openBookingBottomSheet,
                onSwitchRole: _handleSwitchRole,
                onSearch: () {
                  final args = ExploreArgModel(
                    bookingTime: bookingTimeViewModel.bookingTime,
                    userLocation: viewModel.driverLocation.value,
                  );
                  context.pushNamed(AppRoutes.explore.name, extra: args);
                },
              );
            },
          ),
        ];
      },
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Animated upcoming bookings section
                _buildAnimatedSection(
                  child: _buildUpcomingBookingsList(),
                  delay: 0,
                ),
                
                // Animated popular parking section
                _buildAnimatedSection(
                  child: _buildPopularParkingList(),
                  delay: 100,
                ),
                
                // Animated nearby parking section
                _buildAnimatedSection(
                  child: _buildNearbyParkingList(),
                  delay: 200,
                ),
                
                SizedBox(height: 32.h), // Add bottom spacing to prevent clipping
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedSection({
    required Widget child,
    required int delay,
  }) {
    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 600 + delay),
      tween: Tween(begin: 0.0, end: 1.0),
      curve: Curves.easeOutCubic,
      builder: (context, value, _) {
        // Clamp opacity to valid range
        final clampedOpacity = value.clamp(0.0, 1.0);
        return Transform.translate(
          offset: Offset(0, 20 * (1 - clampedOpacity)),
          child: Opacity(
            opacity: clampedOpacity,
            child: child,
          ),
        );
      },
    );
  }

  Widget _buildSectionHeader(String title, {VoidCallback? onSeeAllTap}) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 500),
      tween: Tween(begin: 0.0, end: 1.0),
      curve: Curves.easeOutCubic,
      builder: (context, value, _) {
        final clampedOpacity = value.clamp(0.0, 1.0);
        return Transform.translate(
          offset: Offset(-20 * (1 - clampedOpacity), 0),
          child: Opacity(
            opacity: clampedOpacity,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: context.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 22.sp,
                      color: context.color.tertiary,
                    ),
                  ),
                  if (onSeeAllTap != null)
                    GestureDetector(
                      onTap: onSeeAllTap,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 6.h,
                        ),
                        decoration: BoxDecoration(
                          color: context.color.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: context.color.primary.withValues(alpha: 0.2),
                            width: 1,
                          ),
                        ),
                        child: Text(
                          'See All',
                          style: context.textTheme.bodySmall?.copyWith(
                            color: context.color.primary,
                            fontWeight: FontWeight.w600,
                            fontSize: 14.sp,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // Widget _buildNextBookingSection() {
  //   return Padding(
  //     padding: EdgeInsets.symmetric(horizontal: 16.w),
  //     child: _buildNextBookingCard(),
  //   );
  // }

  // Widget _buildNextBookingCard() {
  //   // Create a sample booking for demonstration
  //   final sampleBooking = BookingEntity(
  //     imageUrl: 'https://picsum.photos/id/133/500/300',
  //     category: 'Car Parking',
  //     rating: 4.9,
  //     name: 'ParkEase Pro',
  //     location: '123 Main Street, New York',
  //     price: 10.00,
  //     status: BookingStatus.ongoing,
  //     cancellable: true,
  //   );
  //
  //   return BookingCard(
  //     booking: sampleBooking,
  //     actions: [
  //       SecondaryButton(
  //         padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
  //         onPressed: () {},
  //         child: Text('Cancel', style: context.textTheme.titleMedium),
  //       ),
  //       PrimaryButton(
  //         padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
  //         text: 'E-Ticket',
  //         onPressed: () {
  //           context.pushNamed(AppRoutes.eTicket.name);
  //         },
  //       ),
  //     ],
  //   );
  // }

  Widget _buildUpcomingBookingsList() {
    return StateBuilder(
      state: viewModel.upcomingBookingsCommand,
      builder: (context, state, _) {
        if (viewModel.upcomingBookingsCommand.isLoading) {
          return Column(
            children: [
              SizedBox(height: 24.h),
              _buildSectionHeader('Upcoming Booking'),
              SizedBox(height: 16.h),
              _buildBookingShimmerList(),
            ],
          );
        } else if (state != null && state.isNotEmpty) {
          return Column(
            children: [
              SizedBox(height: 24.h),
                _buildSectionHeader(
                  'Upcoming Booking',
                  onSeeAllTap: () {
                    // Switch to bookings tab (index 1) programmatically
                    final shell = StatefulNavigationShell.of(context);
                    shell.goBranch(1);
                  },
                ),
              SizedBox(height: 16.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: TweenAnimationBuilder<double>(
                  duration: const Duration(milliseconds: 400),
                  tween: Tween(begin: 0.0, end: 1.0),
                  curve: Curves.easeOutBack,
                  builder: (context, value, _) {
                    final clampedOpacity = value.clamp(0.0, 1.0);
                    final clampedScale = (0.8 + (0.2 * clampedOpacity)).clamp(0.1, 1.0);
                    return Transform.scale(
                      scale: clampedScale,
                      child: Opacity(
                        opacity: clampedOpacity,
                        child: HorizontalBookingCard(
                          booking: state.first,
                          width: double.infinity,
                          index: 0,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        } else {
          return Column(
            children: [
              SizedBox(height: 24.h),
              _buildSectionHeader('Next Booking'),
              SizedBox(height: 16.h),
              EmptyUpcomingBookingsView(
                onRefresh: () {
                  viewModel.upcomingBookingsCommand.execute();
                },
              ),
            ],
          );
        }
      },
    );
  }

  Widget _buildPopularParkingList() {
    return StateBuilder(
      state: viewModel.popularListingCommand,
      builder: (context, state, _) {
        if (viewModel.popularListingCommand.isLoading) {
          return Column(
            children: [
              SizedBox(height: 24.h),
              _buildSectionHeader('Popular Parking'),
              SizedBox(height: 16.h),
              _buildVerticalShimmerList(),
            ],
          );
        } else if (state != null && state.isNotEmpty) {
          return Column(
            children: [
              SizedBox(height: 24.h),
              _buildSectionHeader(
                'Popular Parking',
                onSeeAllTap: () => _navigateToSeeAll(ListingCategory.popular),
              ),
              LayoutBuilder(
                builder: (context, constraints) {
                  // Calculate responsive height based on screen size
                  final screenHeight = MediaQuery.of(context).size.height;
                  final cardHeight = (screenHeight * 0.38).clamp(280.0, 380.0);
                  
                  return SizedBox(
                    height: cardHeight,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                      itemCount: state.length,
                      separatorBuilder: (context, index) => SizedBox(width: 16.w),
                      itemBuilder: (context, index) {
                        final listing = state[index];
                        return TweenAnimationBuilder<double>(
                          duration: Duration(milliseconds: 400 + (index * 100)),
                          tween: Tween(begin: 0.0, end: 1.0),
                          curve: Curves.easeOutBack,
                          builder: (context, value, _) {
                            final clampedOpacity = value.clamp(0.0, 1.0);
                            final clampedScale = (0.8 + (0.2 * clampedOpacity)).clamp(0.1, 1.0);
                            return Transform.scale(
                              scale: clampedScale,
                              child: Opacity(
                                opacity: clampedOpacity,
                                child: VerticalParkingItemCard(
                                  parking: listing,
                                  location: viewModel.driverLocation.value,
                                  onTap: () {
                                    context.pushNamed(
                                      AppRoutes.parkingDetails.name,
                                      extra: listing,
                                    );
                                  },
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  );
                },
              ),
            ],
          );
        } else {
          return Column(
            children: [
              SizedBox(height: 24.h),
              _buildSectionHeader('Popular Parking'),
              SizedBox(height: 16.h),
              EmptyPopularParkingView(
                onRefresh: () {
                  viewModel.fetchListings();
                },
              ),
            ],
          );
        }
      },
    );
  }

  Widget _buildNearbyParkingList() {
    return StateBuilder(
      state: viewModel.nearbyListingCommand,
      builder: (context, state, _) {
        if (viewModel.nearbyListingCommand.isLoading) {
          return Column(
            children: [
              SizedBox(height: 24.h),
              _buildSectionHeader('Nearby Parking'),
              SizedBox(height: 16.h),
              _buildHorizontalShimmerList(),
            ],
          );
        } else if (state != null && state.isNotEmpty) {
          return Column(
            children: [
              SizedBox(height: 24.h),
              _buildSectionHeader(
                'Nearby Parking',
                onSeeAllTap: () => _navigateToSeeAll(ListingCategory.nearby),
              ),
              SizedBox(height: 16.h),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                itemCount: state.length,
                separatorBuilder: (context, index) => SizedBox(height: 16.w),
                itemBuilder: (context, index) {
                  final listing = state[index];
                  return TweenAnimationBuilder<double>(
                    duration: Duration(milliseconds: 300 + (index * 150)),
                    tween: Tween(begin: 0.0, end: 1.0),
                    curve: Curves.easeOutCubic,
                    builder: (context, value, _) {
                      final clampedOpacity = value.clamp(0.0, 1.0);
                      return Transform.translate(
                        offset: Offset(30 * (1 - clampedOpacity), 0),
                        child: Opacity(
                          opacity: clampedOpacity,
                          child: HorizontalParkingItemCard(
                            listing: listing,
                            location: viewModel.driverLocation.value,
                            onTap: () {
                              context.pushNamed(
                                AppRoutes.parkingDetails.name,
                                extra: listing,
                              );
                            },
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          );
        } else {
          return Column(
            children: [
              SizedBox(height: 24.h),
              _buildSectionHeader('Nearby Parking'),
              SizedBox(height: 16.h),
              EmptyNearbyParkingView(
                onUpdateLocation: _openLocationSearchBottomSheet,
              ),
            ],
          );
        }
      },
    );
  }

  Widget _buildVerticalShimmerList() {
    // For popular parking - horizontal scroll with vertical cards
    return LayoutBuilder(
      builder: (context, constraints) {
        // Calculate responsive height based on screen size
        final screenHeight = MediaQuery.of(context).size.height;
        final cardHeight = (screenHeight * 0.38).clamp(280.0, 350.0);
        
        return SizedBox(
          height: cardHeight,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            itemCount: 3,
            separatorBuilder: (context, index) => SizedBox(width: 16.w),
            itemBuilder: (context, index) {
              return const VerticalParkingItemShimmer();
            },
          ),
        );
      },
    );
  }

  Widget _buildHorizontalShimmerList() {
    // For nearby parking - vertical scroll with horizontal cards
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      itemCount: 3,
      separatorBuilder: (context, index) => SizedBox(height: 16.h),
      itemBuilder: (context, index) {
        return const HorizontalParkingItemShimmer();
      },
    );
  }

  Widget _buildBookingShimmerList() {
    // For next booking - single full width shimmer
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: const HorizontalBookingShimmer(width: double.infinity,),
    );
  }

  void _openLocationSearchBottomSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return LocationSearchScreen(
          onUseCurrentLocation: () async {
            await viewModel.onSelectCurrentLocation();
            viewModel.fetchListings();
          },
          onPlaceSelected: (placeId) async {
            await viewModel.selectPlace(placeId);
            viewModel.fetchListings();
            // Handle place selection if needed
          },
        );
      },
    );
  }

  void _navigateToSeeAll(ListingCategory category) {
    context.pushNamed(
      AppRoutes.parkingSeeAll.name,
      extra: {
        'category': category,
        'userLocation': viewModel.driverLocation.value,
      },
    );
  }

  void _handleSwitchRole() {
    viewModel.switchRoleCommand.execute(
      onLoading: (value) {
        if (value) {
          showLoading(lottieAsset: AppAssets.jsonSwitch);
        } else {
          hideLoading();
        }
      },
      onSuccess: (value) {
        if (value == UserRole.host) {
          context.goNamed(AppRoutes.hostHome.name);
        } else {
          context.goNamed(AppRoutes.driverHome.name);
        }
      },
    );
  }
}
