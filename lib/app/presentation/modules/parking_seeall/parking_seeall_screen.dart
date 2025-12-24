
import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/domain/entities/place_entity.dart';
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/domain/model/listing_category.dart';
import 'package:music_near_me/app/presentation/modules/parking_seeall/view_model/parking_seeall_view_model.dart';
import 'package:music_near_me/app/presentation/modules/parking_seeall/widget/empty_parking_list_view.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_app_bar.dart';
import 'package:music_near_me/app/presentation/shared/widget/horizontal_parking_item_card.dart';
import 'package:music_near_me/app/presentation/shared/widget/horizontal_parking_item_shimmer.dart';
import 'package:music_near_me/app/presentation/shared/widget/paging_scroll_view.dart';
import 'package:music_near_me/app/presentation/shared/widget/search_text_field.dart';
import 'package:music_near_me/app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ParkingSeeAllScreen extends StatefulWidget {
  final ListingCategory category;
  final PlaceEntity? userLocation;

  const ParkingSeeAllScreen({
    super.key,
    required this.category,
    this.userLocation,
  });

  @override
  State<ParkingSeeAllScreen> createState() => _ParkingSeeAllScreenState();
}

class _ParkingSeeAllScreenState extends ScreenState<ParkingSeeAllScreen>
    with TickerProviderStateMixin {
  late final ParkingSeeAllViewModel viewModel = factoryViewModel(
    () => ParkingSeeAllViewModel(
      category: widget.category,
      userLocation: widget.userLocation,
    ),
  );
  final TextEditingController _searchController = TextEditingController();
  
  // Animation controllers
  late AnimationController _listAnimationController;
  late AnimationController _searchAnimationController;
  late AnimationController _fadeAnimationController;
  
  // Animations
  late Animation<double> _searchFadeAnimation;
  late Animation<Offset> _searchSlideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _initialize();
  }
  
  void _initializeAnimations() {
    // List animation controller for staggered animations
    _listAnimationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    
    // Search animation controller
    _searchAnimationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    
    // Fade animation controller for transitions
    _fadeAnimationController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    
    // Initialize animations
    _searchFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _searchAnimationController,
      curve: Curves.easeOutCubic,
    ));
    
    _searchSlideAnimation = Tween<Offset>(
      begin: const Offset(0, -0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _searchAnimationController,
      curve: Curves.easeOutBack,
    ));
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeAnimationController,
      curve: Curves.easeInOut,
    ));
    
    // Start initial animations
    _searchAnimationController.forward();
    _fadeAnimationController.forward();
  }

  void _initialize() async {
    // Small delay to ensure proper initialization
    await Future<void>.delayed(const Duration(milliseconds: 300));

    viewModel.parkingsPagingState.execute(
      onError: onError,
      onSuccess: (listings) {
        // Success callback - shimmer will automatically hide
        // Start list animations after data loads
        _listAnimationController.forward();
      },
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    _listAnimationController.dispose();
    _searchAnimationController.dispose();
    _fadeAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Column(
          children: [
            _buildSearchSection(context),
            Expanded(
              child: PagingScrollView<Listing>(
                pagingState: viewModel.parkingsPagingState,
                onLoadNextPage: () => viewModel.parkingsPagingState.executeNext(),
                onRefresh: () async {
                  viewModel.clearSearch();
                  // Reset and restart animations on refresh
                  _listAnimationController.reset();
                  viewModel.parkingsPagingState.refresh(
                    onError: onError,
                    onSuccess: (listings) {
                      // Success callback - shimmer will automatically hide
                      _listAnimationController.forward();
                    },
                  );
                },
                loadingWidget: _buildShimmerList(),
                scrollableBuilder: (context) {
                  return StateBuilder(
                    state: viewModel.filteredParkingsState,
                    builder: (context, states, _) {
                      final filteredParkings = viewModel.filteredParkings;
                      return ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        itemCount: filteredParkings.length,
                        separatorBuilder:
                            (context, index) => SizedBox(height: 16.h),
                      itemBuilder: (context, index) {
                        final listing = filteredParkings[index];
                        return _buildAnimatedListItem(listing, index, filteredParkings.length);
                      },
                      );
                    },
                  );
                },
                emptyWidget: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: EmptyParkingListView(
                    key: ValueKey('empty_${viewModel.searchQuery}'),
                    category: widget.category,
                    searchQuery: viewModel.searchQuery,
                    onClearSearch: () {
                      _searchController.clear();
                      viewModel.clearSearch();
                    },
                    onRefresh: () {
                      _listAnimationController.reset();
                      viewModel.parkingsPagingState.refresh(
                        onError: onError,
                        onSuccess: (listings) {
                          // Success callback - shimmer will automatically hide
                          _listAnimationController.forward();
                        },
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    final title =
        widget.category == ListingCategory.nearby
            ? 'Nearby Parking'
            : 'Popular Parking';

    return CustomAppBar(
      title: title,
      centerTitle: true,
    );
  }

  Widget _buildSearchSection(BuildContext context) {
    return SlideTransition(
      position: _searchSlideAnimation,
      child: FadeTransition(
        opacity: _searchFadeAnimation,
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: SearchTextField(
            controller: _searchController,
            hintText: 'Search parking spaces...',
            onChanged: (value) {
              viewModel.searchParkings(value);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedListItem(Listing listing, int index, int totalItems) {
    // Create staggered animation for each list item with dynamic timing
    // Ensure all items complete animation within the controller duration
    const maxDelay = 400; // Maximum delay for staggered effect (ms)
    const animationDuration = 800; // Total animation duration (ms)
    
    // Calculate delay as percentage of max delay based on item position
    final delayPercentage = totalItems > 1 ? (index / (totalItems - 1)) : 0.0;
    final animationDelay = (maxDelay * delayPercentage).round();
    
    return AnimatedBuilder(
      animation: _listAnimationController,
      builder: (context, child) {
        // Calculate animation progress for this specific item
        // Ensure each item gets at least 400ms to animate
        final normalizedDelay = animationDelay / animationDuration;
        
        // Calculate animation progress with proper bounds checking
        final rawProgress = _listAnimationController.value - normalizedDelay;
        final denominator = 1.0 - normalizedDelay;
        
        final animationProgress = denominator > 0.0
            ? Curves.easeOutCubic.transform((rawProgress / denominator).clamp(0.0, 1.0))
            : _listAnimationController.value > 0.0 ? 1.0 : 0.0;
        
        // Slide and fade animation
        final slideOffset = Tween<Offset>(
          begin: const Offset(0.3, 0),
          end: Offset.zero,
        ).transform(animationProgress);
        
        final opacity = Tween<double>(
          begin: 0.0,
          end: 1.0,
        ).transform(animationProgress);
        
        final scale = Tween<double>(
          begin: 0.8,
          end: 1.0,
        ).transform(animationProgress);
        
        return Transform.translate(
          offset: Offset(slideOffset.dx * 50, slideOffset.dy),
          child: Transform.scale(
            scale: scale,
            child: Opacity(
              opacity: opacity,
              child: GestureDetector(
                onTap: () {
                  // Add a subtle scale animation on tap
                  _animateItemTap(() {
                    context.pushNamed(
                      AppRoutes.parkingDetails.name,
                      extra: listing,
                    );
                  });
                },
                child: HorizontalParkingItemCard(listing: listing),
              ),
            ),
          ),
        );
      },
    );
  }
  
  void _animateItemTap(VoidCallback onTap) {
    // Create a quick scale animation for tap feedback
    final controller = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    
    controller.forward().then((_) {
      controller.reverse().then((_) {
        controller.dispose();
        onTap();
      });
    });
  }

  Widget _buildShimmerList() {
    // Show horizontal shimmer cards in vertical list with staggered animation
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      itemCount: 3,
      separatorBuilder: (context, index) => SizedBox(height: 16.h),
      itemBuilder: (context, index) {
        return TweenAnimationBuilder<double>(
          duration: Duration(milliseconds: 400 + (index * 150)),
          tween: Tween<double>(begin: 0.0, end: 1.0),
          curve: Curves.easeOutCubic,
          builder: (context, value, child) {
            return Transform.translate(
              offset: Offset((1 - value) * 30, 0),
              child: Opacity(
                opacity: value,
                child: Transform.scale(
                  scale: 0.8 + (0.2 * value),
                  child: const HorizontalParkingItemShimmer(),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
