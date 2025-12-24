import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/domain/model/booking_data.dart';
import 'package:music_near_me/app/domain/model/vehicle.dart';
import 'package:music_near_me/app/presentation/modules/select_vehicle/view_model/select_vehicle_view_model.dart';
import 'package:music_near_me/app/presentation/modules/select_vehicle/widgets/vehicle_card.dart';
import 'package:music_near_me/app/presentation/modules/select_vehicle/widgets/continue_button_section.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_app_bar.dart';
import 'package:music_near_me/app/presentation/shared/widget/paging_scroll_view.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/routes/app_routes.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SelectVehicleScreen extends StatefulWidget {
  final BookingData bookingData;

  const SelectVehicleScreen({super.key, required this.bookingData});

  @override
  State<SelectVehicleScreen> createState() => _SelectVehicleScreenState();
}

class _SelectVehicleScreenState extends ScreenState<SelectVehicleScreen> {
  late final SelectVehicleViewModel viewModel = factoryViewModel(
    () => SelectVehicleViewModel(),
  );
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() => setState(() {}));
    _initialize();
  }

  void _initialize() async {
    // 300 ms delay
    await Future<void>.delayed(const Duration(milliseconds: 300));

    viewModel.vehiclesPagingState.execute(
      onLoading: (isLoading) {
        if (isLoading) {
          showLoading(lottieAsset: AppAssets.jsonParkSightLoader);
        }
      },
      onError: onError,
      onSuccess: (vehicles) {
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
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        backgroundColor: Colors.white,
        title: 'Select Vehicle',
        centerTitle: true,
        actions: [
          Padding(
            padding: EdgeInsets.all(8.w),
            child: CircleIconButton(
              icon: Icons.add,
              onPressed: () async {
                final res = await context.pushNamed(AppRoutes.addVehicle.name);

                if (res is bool && res) {
                  viewModel.vehiclesPagingState.refresh(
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
              },
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildSearchSection(context),
          Expanded(
            child: PagingScrollView<Vehicle>(
              pagingState: viewModel.vehiclesPagingState,
              onLoadNextPage: () => viewModel.vehiclesPagingState.executeNext(),
              onRefresh: () async {
                viewModel.clearSearch();
                viewModel.vehiclesPagingState.refresh(
                  onLoading: (isLoading) {
                    if (isLoading) {
                      showLoading(lottieAsset: AppAssets.jsonParkSightLoader);
                    }
                  },
                  onError: onError,
                  onSuccess: (vehicles) {
                    hideLoading();
                  },
                );
              },
              scrollableBuilder: (context) {
                return MultiStateBuilder(
                  states: [
                    viewModel.filteredVehiclesState,
                    viewModel.selectedVehicleState,
                  ],
                  builder: (context, states, _) {
                    final filteredVehicles = viewModel.filteredVehicles;

                    // Show empty state if no filtered vehicles
                    if (filteredVehicles.isEmpty) {
                      return _buildEmptyState();
                    }

                    return ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.symmetric(horizontal: dimen_16.w),
                      itemCount: filteredVehicles.length,
                      separatorBuilder: (context, index) =>
                          SizedBox(height: dimen_8.h),
                      itemBuilder: (context, index) {
                        final vehicle = filteredVehicles[index];
                        final selectedVehicle =
                            viewModel.selectedVehicleState.value;
                        return VehicleCard(
                          vehicle: vehicle,
                          isSelected: selectedVehicle?.id == vehicle.id,
                          onTap: () {
                            viewModel.selectVehicle(vehicle);
                          },
                        );
                      },
                    );
                  },
                );
              },
              emptyWidget: _buildEmptyState(),
            ),
          ),
          StateBuilder(
            state: viewModel.selectedVehicleState,
            builder: (_, state, _) {
              return ContinueButtonSection(
                onPressed: state == null
                    ? null
                    : () {
                        final selectedVehicle =
                            viewModel.selectedVehicleState.value;
                        final bookingData = widget.bookingData.copyWith(
                          vehicle: selectedVehicle!,
                        );
                        context.pushNamed(
                          AppRoutes.paymentMethod.name,
                          extra: bookingData,
                        );
                      },
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSearchSection(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(dimen_16.w),
      child: _buildCustomSearchField(context),
    );
  }

  Widget _buildCustomSearchField(BuildContext context) {
    return Container(
      height: 44.h,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22.r), // Fully rounded ends
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextFormField(
        controller: _searchController,
        onChanged: (value) {
          viewModel.searchVehicles(value);
        },
        style: context.textTheme.bodyMedium?.copyWith(
          fontSize: 14.sp,
          color: context.color.onSurface,
        ),
        decoration: InputDecoration(
          hintText: 'Search by brand, model, or plate...',
          hintStyle: context.textTheme.bodyMedium?.copyWith(
            fontSize: 14.sp,
            color: context.color.onSurfaceVariant.withValues(alpha: 0.6),
          ),
          prefixIcon: Icon(
            Icons.search,
            color: context.color.primary,
            size: 20.sp,
          ),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  icon: Icon(
                    Icons.clear,
                    color: context.color.onSurfaceVariant,
                    size: 18.sp,
                  ),
                  onPressed: () {
                    _searchController.clear();
                    viewModel.searchVehicles('');
                  },
                )
              : null,
          filled: true,
          fillColor: Colors.transparent,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 12.h,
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

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.all(32.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: context.color.outline.withValues(alpha: 0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8.0,
            offset: const Offset(0, 2),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Gradient background icon
          Container(
            width: 80.w,
            height: 80.h,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  context.color.primary.withValues(alpha: 0.1),
                  context.color.tertiary.withValues(alpha: 0.05),
                ],
              ),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Icon(
              viewModel.searchQuery.isNotEmpty
                  ? Icons.search_off
                  : Icons.directions_car_outlined,
              size: 40.sp,
              color: context.color.primary,
            ),
          ),
          SizedBox(height: 20.h),

          // Title
          Text(
            viewModel.searchQuery.isNotEmpty
                ? 'No vehicles found'
                : 'No vehicles yet',
            style: context.textTheme.titleLarge?.copyWith(
              color: context.color.tertiary,
              fontWeight: FontWeight.w600,
              fontSize: 18.sp,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8.h),

          // Description
          Text(
            viewModel.searchQuery.isNotEmpty
                ? 'Try adjusting your search criteria or check your spelling'
                : 'Add your first vehicle to get started with parking bookings',
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.color.outline,
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              height: 1.4,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20.h),

          // Action button
          if (viewModel.searchQuery.isNotEmpty) ...[
            GestureDetector(
              onTap: () {
                _searchController.clear();
                viewModel.clearSearch();
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: context.color.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: context.color.primary.withValues(alpha: 0.2),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.clear,
                      size: 16.sp,
                      color: context.color.primary,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      'Clear Search',
                      style: TextStyle(
                        color: context.color.primary,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ] else ...[
            GestureDetector(
              onTap: () async {
                final res = await context.pushNamed(AppRoutes.addVehicle.name);
                if (res is bool && res) {
                  viewModel.vehiclesPagingState.refresh(
                    onLoading: (isLoading) {
                      if (isLoading) {
                        showLoading(lottieAsset: AppAssets.jsonParkSightLoader);
                      } else {
                        hideLoading();
                      }
                    },
                    onError: onError,
                    onSuccess: (vehicles) {
                      hideLoading();
                    },
                  );
                }
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: context.color.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: context.color.primary.withValues(alpha: 0.2),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.add, size: 16.sp, color: context.color.primary),
                    SizedBox(width: 8.w),
                    Text(
                      'Add Vehicle',
                      style: TextStyle(
                        color: context.color.primary,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
