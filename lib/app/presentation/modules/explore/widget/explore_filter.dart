import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/domain/model/parking_type.dart';
import 'package:music_near_me/app/domain/model/space_type.dart';
import 'package:music_near_me/app/presentation/modules/explore/model/filter_options.dart';
import 'package:music_near_me/app/presentation/modules/explore/view_model/explore_filter_view_model.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_app_bar.dart';
import 'package:music_near_me/app/presentation/shared/widget/drop_down_text_field.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';

class ExploreFilter extends StatelessWidget {
  final ExploreFilterViewModel viewModel;
  final void Function(FilterOptions)? onApplyFilters;
  final void Function()? onResetFilters;

  const ExploreFilter({
    required this.viewModel,
    this.onApplyFilters,
    this.onResetFilters,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Filter & Sort',
        backgroundColor: context.color.surface,
        centerTitle: true,
        elevation: 0,
      ),
      backgroundColor: context.color.surface,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(vertical: 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: _buildSectionCard(
                      context,
                      title: 'Sort By',
                      child: _buildSortByContent(context),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: _buildSectionCard(
                      context,
                      title: 'Price Range (Per Hour)',
                      child: _buildPriceRangeContent(context),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: _buildSectionCard(
                      context,
                      title: 'Space Type',
                      child: _buildSpaceTypeContent(context),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: _buildSectionCard(
                      context,
                      title: 'Parking Type',
                      child: _buildParkingTypeContent(context),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: _buildSectionCard(
                      context,
                      title: 'Amenities',
                      child: _buildAmenitiesContent(context),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: _buildSectionCard(
                      context,
                      title: 'Accessibility Features',
                      child: _buildAccessibilityFeaturesContent(context),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: _buildSectionCard(
                      context,
                      title: 'Availability',
                      child: _build24x7AvailableContent(context),
                    ),
                  ),
                  SizedBox(height: 32.h),
                ],
              ),
            ),
          ),
          _buildBottomActions(context),
        ],
      ),
    );
  }

  Widget _buildSectionCard(
    BuildContext context, {
    required String title,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: EdgeInsets.all(20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: context.color.onSurface,
            ),
          ),
          SizedBox(height: 16.h),
          SizedBox(width: double.infinity, child: child),
        ],
      ),
    );
  }

  Widget _buildSortByContent(BuildContext context) {
    return StateBuilder(
      state: viewModel.filterOptions,
      builder: (context, filterOptions, _) {
        return DropDownTextField<SortBy>(
          hintText: 'Select sorting option',
          value: filterOptions.sortBy,
          items: SortBy.values.map((sortBy) {
            return DropdownMenuItem<SortBy>(
              value: sortBy,
              child: Text(sortBy.displayName),
            );
          }).toList(),
          onChanged: (SortBy? value) {
            if (value != null) {
              viewModel.updateSortBy(value);
            }
          },
        );
      },
    );
  }

  Widget _buildPriceRangeContent(BuildContext context) {
    return StateBuilder(
      state: viewModel.filterOptions,
      builder: (context, filterOptions, _) {
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: context.color.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(
                      color: context.color.primary.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Text(
                    '\$${filterOptions.minPrice.toInt()}',
                    style: context.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: context.color.primary,
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: context.color.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(
                      color: context.color.primary.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Text(
                    filterOptions.maxPrice >= 100
                        ? '\$100+'
                        : '\$${filterOptions.maxPrice.toInt()}',
                    style: context.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: context.color.primary,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: context.color.primary,
                inactiveTrackColor: context.color.primary.withValues(
                  alpha: 0.2,
                ),
                thumbColor: context.color.primary,
                overlayColor: context.color.primary.withValues(alpha: 0.1),
                valueIndicatorColor: context.color.primary,
                trackHeight: 4.h,
              ),
              child: RangeSlider(
                values: RangeValues(
                  filterOptions.minPrice,
                  filterOptions.maxPrice,
                ),
                min: 0,
                max: 100,
                divisions: 20,
                labels: RangeLabels(
                  '\$${filterOptions.minPrice.toInt()}',
                  filterOptions.maxPrice >= 100
                      ? '\$100+'
                      : '\$${filterOptions.maxPrice.toInt()}',
                ),
                onChanged: (RangeValues values) {
                  viewModel.updatePriceRange(values.start, values.end);
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSpaceTypeContent(BuildContext context) {
    return StateBuilder(
      state: viewModel.filterOptions,
      builder: (context, filterOptions, _) {
        return Wrap(
          spacing: 12.w,
          runSpacing: 12.h,
          children: SpaceType.values
              .where((type) => type != SpaceType.none)
              .map((spaceType) {
                final isSelected = viewModel.isSpaceTypeSelected(spaceType);
                return _buildModernFilterChip(
                  context,
                  label: _getSpaceTypeDisplayName(spaceType),
                  isSelected: isSelected,
                  onTap: () => viewModel.toggleSpaceType(spaceType),
                );
              })
              .toList(),
        );
      },
    );
  }

  Widget _buildParkingTypeContent(BuildContext context) {
    return StateBuilder(
      state: viewModel.filterOptions,
      builder: (context, filterOptions, _) {
        return Wrap(
          spacing: 12.w,
          runSpacing: 12.h,
          children: ParkingType.values.map((parkingType) {
            final isSelected = viewModel.isParkingTypeSelected(parkingType);
            return _buildModernFilterChip(
              context,
              label: parkingType.name,
              isSelected: isSelected,
              onTap: () => viewModel.toggleParkingType(parkingType),
            );
          }).toList(),
        );
      },
    );
  }

  Widget _buildAmenitiesContent(BuildContext context) {
    return StateBuilder(
      state: viewModel.amenities,
      builder: (context, amenities, _) {
        if (amenities.isEmpty) {
          return StateBuilder(
            state: viewModel.isLoadingAmenities,
            builder: (context, isLoading, _) {
              if (isLoading) {
                return Center(
                  child: Container(
                    padding: EdgeInsets.all(24.w),
                    child: CircularProgressIndicator(
                      color: context.color.primary,
                      strokeWidth: 2.5,
                    ),
                  ),
                );
              }
              return Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: context.color.surfaceContainerHighest.withValues(
                    alpha: 0.3,
                  ),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: context.color.onSurfaceVariant,
                      size: 20.sp,
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Text(
                        'No amenities available',
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: context.color.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        }

        return StateBuilder(
          state: viewModel.filterOptions,
          builder: (context, filterOptions, _) {
            return Wrap(
              spacing: 12.w,
              runSpacing: 12.h,
              children: amenities.map((amenity) {
                final isSelected = viewModel.isAmenitySelected(amenity.name);
                return _buildModernFilterChip(
                  context,
                  label: amenity.name,
                  isSelected: isSelected,
                  onTap: () => viewModel.toggleAmenity(amenity.name),
                );
              }).toList(),
            );
          },
        );
      },
    );
  }

  Widget _buildAccessibilityFeaturesContent(BuildContext context) {
    return StateBuilder(
      state: viewModel.accessibilityFeatures,
      builder: (context, features, _) {
        if (features.isEmpty) {
          return StateBuilder(
            state: viewModel.isLoadingAccessibilityFeatures,
            builder: (context, isLoading, _) {
              if (isLoading) {
                return Center(
                  child: Container(
                    padding: EdgeInsets.all(24.w),
                    child: CircularProgressIndicator(
                      color: context.color.primary,
                      strokeWidth: 2.5,
                    ),
                  ),
                );
              }
              return Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: context.color.surfaceContainerHighest.withValues(
                    alpha: 0.3,
                  ),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.accessibility,
                      color: context.color.onSurfaceVariant,
                      size: 20.sp,
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Text(
                        'No accessibility features available',
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: context.color.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        }

        return StateBuilder(
          state: viewModel.filterOptions,
          builder: (context, filterOptions, _) {
            return Wrap(
              spacing: 12.w,
              runSpacing: 12.h,
              children: features.map((feature) {
                final isSelected = viewModel.isAccessibilityFeatureSelected(
                  feature.name,
                );
                return _buildModernFilterChip(
                  context,
                  label: feature.name,
                  isSelected: isSelected,
                  onTap: () =>
                      viewModel.toggleAccessibilityFeature(feature.name),
                );
              }).toList(),
            );
          },
        );
      },
    );
  }

  Widget _build24x7AvailableContent(BuildContext context) {
    return StateBuilder(
      state: viewModel.filterOptions,
      builder: (context, filterOptions, _) {
        return GestureDetector(
          onTap: () =>
              viewModel.toggle24x7Available(!filterOptions.isAvailable24x7),
          child: Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: filterOptions.isAvailable24x7
                  ? context.color.primary.withValues(alpha: 0.1)
                  : Colors.grey.shade50,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: filterOptions.isAvailable24x7
                    ? context.color.primary.withValues(alpha: 0.3)
                    : Colors.grey.shade300,
                width: 1.5,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 24.w,
                  height: 24.h,
                  decoration: BoxDecoration(
                    color: filterOptions.isAvailable24x7
                        ? context.color.primary
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(6.r),
                    border: Border.all(
                      color: filterOptions.isAvailable24x7
                          ? context.color.primary
                          : Colors.grey.shade400,
                      width: 2,
                    ),
                  ),
                  child: filterOptions.isAvailable24x7
                      ? Icon(Icons.check, color: Colors.white, size: 16.sp)
                      : null,
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '24/7 Available',
                        style: context.textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: filterOptions.isAvailable24x7
                              ? context.color.primary
                              : context.color.onSurface,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        'Show only parking spaces available 24 hours',
                        style: context.textTheme.bodySmall?.copyWith(
                          color: context.color.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.access_time,
                  color: filterOptions.isAvailable24x7
                      ? context.color.primary
                      : Colors.grey.shade500,
                  size: 20.sp,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBottomActions(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: Container(
                height: 48.h,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: context.color.primary.withValues(alpha: 0.3),
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {
                      viewModel.resetFilters();
                      onResetFilters?.call();
                      context.pop();
                    },
                    borderRadius: BorderRadius.circular(12.r),
                    child: Center(
                      child: Text(
                        'Reset',
                        style: context.textTheme.bodyLarge?.copyWith(
                          color: context.color.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              flex: 2,
              child: Container(
                height: 48.h,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      context.color.primary,
                      context.color.primary.withValues(alpha: 0.8),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12.r),
                  boxShadow: [
                    BoxShadow(
                      color: context.color.primary.withValues(alpha: 0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {
                      final filterOptions = viewModel.applyFilters();
                      context.pop();
                      onApplyFilters?.call(filterOptions);
                    },
                    borderRadius: BorderRadius.circular(12.r),
                    child: Center(
                      child: StateBuilder(
                        state: viewModel.filterOptions,
                        builder: (context, filterOptions, _) {
                          final activeFilterCount = _getActiveFilterCount(
                            filterOptions,
                          );
                          return Text(
                            activeFilterCount > 0
                                ? 'Apply ($activeFilterCount)'
                                : 'Apply Filters',
                            style: context.textTheme.bodyLarge?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModernFilterChip(
    BuildContext context, {
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: isSelected
              ? context.color.primary.withValues(alpha: 0.1)
              : Colors.grey.shade50,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: isSelected
                ? context.color.primary.withValues(alpha: 0.4)
                : Colors.grey.shade300,
            width: 1.5,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: context.color.primary.withValues(alpha: 0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isSelected) ...[
              Icon(
                Icons.check_circle,
                color: context.color.primary,
                size: 16.sp,
              ),
              SizedBox(width: 6.w),
            ],
            Text(
              label,
              style: context.textTheme.bodyMedium?.copyWith(
                color: isSelected
                    ? context.color.primary
                    : context.color.onSurface,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getSpaceTypeDisplayName(SpaceType spaceType) {
    switch (spaceType) {
      case SpaceType.compact:
        return 'Compact';
      case SpaceType.standard:
        return 'Standard';
      case SpaceType.large:
        return 'Large';
      case SpaceType.none:
        return 'None';
    }
  }

  int _getActiveFilterCount(FilterOptions options) {
    int count = 0;
    if (options.sortBy != SortBy.recommended) count++;
    if (options.minPrice != 0.0 || options.maxPrice != 100.0) count++;
    if (options.spaceTypes.isNotEmpty) count++;
    if (options.parkingTypes.isNotEmpty) count++;
    if (options.amenityNames.isNotEmpty) count++;
    if (options.accessibilityFeatureNames.isNotEmpty) count++;
    if (options.isAvailable24x7) count++;
    return count;
  }
}
