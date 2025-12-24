
import 'package:music_near_me/app/core/services/permission_manager.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/view_model/listing_location_view_model.dart';
import 'package:music_near_me/app/domain/entities/place_entity.dart';
import 'package:music_near_me/app/presentation/modules/location_search/widget/location_search_item.dart';
import 'package:music_near_me/app/presentation/modules/location_search/widget/search_current_location_button.dart';
import 'package:music_near_me/app/presentation/shared/widget/search_text_field.dart';
import 'package:music_near_me/app/presentation/styles/colors.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/widgets/add_parking_step_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

  

/// Standalone widget for the "Parking Location" step.
/// Mirrors the design used in Add Parking and can be reused elsewhere.
class ListingLocationStep extends StatefulWidget {
  final ListingLocationViewModel viewModel;
  final void Function(PlaceEntity place)? onLocationSelected;
  final VoidCallback? onNext; // Optional callback for next action

  const ListingLocationStep({
    super.key,
    required this.viewModel,
    this.onLocationSelected,
    this.onNext,
  });

  @override
  State<ListingLocationStep> createState() => _ListingLocationStepState();
}

class _ListingLocationStepState extends State<ListingLocationStep> {
  late final ListingLocationViewModel vm;
  final TextEditingController _addressSearchController =
      TextEditingController();

  @override
  void initState() {
    super.initState();
    vm = widget.viewModel;
    widget.viewModel.nextSignal.addListener(_onNextListener);

    // Listen to selected place changes to update search field
    vm.selectedPlaceState.addListener(_onSelectedPlaceChanged);
  }

  @override
  void dispose() {
    _addressSearchController.dispose();
    widget.viewModel.nextSignal.removeListener(_onNextListener);
    vm.selectedPlaceState.removeListener(_onSelectedPlaceChanged);
    super.dispose();
  }

  void _onSelectedPlaceChanged() {
    // Only update search field when user manually selects a place, not for pre-population
    // This method is now only used for real-time updates during search
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: dimen_8.h),
                const AddParkingStepHeader(
                  title: 'Where\'s your parking?',
                  description: 'Add full street address of the parking spot.',
                ),
                SizedBox(height: dimen_24.h),

                // Show selected location if available
                StateBuilder(
                  state: vm.selectedPlaceState,
                  builder: (context, _, __) {
                    final selectedPlace = vm.selectedPlace;
                    if (selectedPlace != null) {
                      return Container(
                        padding: EdgeInsets.all(16.w),
                        decoration: BoxDecoration(
                          color: context.color.surface,
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: context.color.outline.withValues(alpha: 0.3),
                            width: 1,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.location_on,
                                  color: context.color.primary,
                                  size: 20.w,
                                ),
                                SizedBox(width: 8.w),
                                Text(
                                  'Selected Location',
                                  style: context.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: context.color.onSurface,
                                  ),
                                ),
                                const Spacer(),
                                IconButton(
                                  onPressed: () {
                                    vm.clearSelectedPlace();
                                    _addressSearchController.clear();
                                  },
                                  icon: Icon(
                                    Icons.close,
                                    size: 18.w,
                                    color: context.color.outline,
                                  ),
                                  padding: EdgeInsets.zero,
                                  constraints: BoxConstraints(
                                    minWidth: 24.w,
                                    minHeight: 24.h,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              selectedPlace.formattedAddress,
                              style: context.textTheme.bodyMedium?.copyWith(
                                color: context.color.onSurface,
                              ),
                            ),
                            if ((selectedPlace.city?.isNotEmpty ?? false) ||
                                (selectedPlace.state?.isNotEmpty ?? false)) ...[
                              SizedBox(height: 4.h),
                              Text(
                                '${selectedPlace.city?.isNotEmpty == true ? selectedPlace.city : ''}${(selectedPlace.city?.isNotEmpty == true) && (selectedPlace.state?.isNotEmpty == true) ? ', ' : ''}${selectedPlace.state?.isNotEmpty == true ? selectedPlace.state : ''}',
                                style: context.textTheme.bodySmall?.copyWith(
                                  color: context.color.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ],
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),

                // Add spacing if location is selected
                StateBuilder(
                  state: vm.selectedPlaceState,
                  builder: (context, _, __) {
                    return vm.selectedPlace != null
                        ? SizedBox(height: 16.h)
                        : const SizedBox.shrink();
                  },
                ),

                // Address search field
                SearchTextField(
                  hintText: 'Golden Avenue',
                  controller: _addressSearchController,
                  onChanged: vm.onSearchQueryChanged,
                ),
                SizedBox(height: dimen_24.h),

                // Use current location (same as location search screen)
                SearchCurrentLocationButton(
                  onTap: () async {
                    final hasLocationPermission = await PermissionManager
                        .instance
                        .requestLocationPermission(context: context);

                    if (!hasLocationPermission) {
                      return;
                    }
                    final result = await vm.selectCurrentLocation();
                    result?.when(
                      onSuccess: (value) {
                        if (value != null) {
                          // Just store in ViewModel, don't pass to parent yet
                          // widget.onLocationSelected?.call(value);
                        }
                      },
                    );
                  },
                ),
                Divider(color: context.color.outline),
                SizedBox(height: dimen_12.h),

                // Search results label
                Text(
                  'SEARCH RESULT',
                  style: context.textTheme.labelMedium?.copyWith(
                    color: darkGrey,
                    letterSpacing: 1.5,
                  ),
                ),
                SizedBox(height: dimen_8.h),

                // Results from view model (same pattern as location_search_screen.dart)
                StateBuilder(
                  state: vm.searchPlaceCommand,
                  builder: (context, _, __) {
                    final results = vm.searchResults;
                    if (results.isEmpty) {
                      return Container(
                        height: 100.h, // Fixed height for empty state
                        child: Center(
                          child: Text(
                            'No results',
                            style: context.textTheme.titleSmall?.copyWith(
                              color: darkGrey,
                            ),
                          ),
                        ),
                      );
                    }
                    // Use Column instead of ListView to avoid Expanded conflicts
                    return Column(
                      children: [
                        for (
                          int index = 0;
                          index < results.length;
                          index++
                        ) ...[
                          LocationSearchItem(
                            place: results[index],
                            onTap: () async {
                              final result = await vm.selectPlaceById(
                                results[index].placeId,
                              );
                              result?.when(
                                onSuccess: (value) {
                                  if (value != null) {
                                    // Just store in ViewModel, don't pass to parent yet
                                    // widget.onLocationSelected?.call(value);
                                  }
                                  FocusScope.of(context).unfocus();
                                },
                              );
                            },
                          ),
                          if (index < results.length - 1)
                            SizedBox(height: dimen_8.h),
                        ],
                      ],
                    );
                  },
                ),
                SizedBox(height: dimen_24.h),
              ],
            ),
          ),
        );
      },
    );
  }

  void _onNextListener() {
    // Pass the selected location to parent when next is triggered
    final selectedPlace = vm.selectedPlace;
    if (selectedPlace != null && widget.onLocationSelected != null) {
      widget.onLocationSelected!(selectedPlace);
    }
    widget.onNext?.call();
  }
}
