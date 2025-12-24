
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/view_model/listing_facilities_view_model.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/widgets/add_parking_step_header.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/widgets/facility_item.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ListingFacilitiesStep extends StatefulWidget {
  final ListingFacilitiesViewModel viewModel;
  final VoidCallback? onNext;
  final void Function(List<String>)? onSaveAmenitiesDraft;
  final void Function(List<String>)? onSaveAccessibilityFeaturesDraft;

  const ListingFacilitiesStep({
    required this.viewModel,
    super.key,
    this.onNext,
    this.onSaveAmenitiesDraft,
    this.onSaveAccessibilityFeaturesDraft,
  });

  @override
  State<ListingFacilitiesStep> createState() => _ListingFacilitiesStepState();
}

class _ListingFacilitiesStepState extends State<ListingFacilitiesStep> {
  @override
  void initState() {
    widget.viewModel.nextSignal.addListener(_onNextListener);
    super.initState();
  }

  @override
  void dispose() {
    widget.viewModel.nextSignal.removeListener(_onNextListener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: constraints.maxHeight - dimen_40.h,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: dimen_8.h),

                const AddParkingStepHeader(
                  title: 'Lets describe your parking facilities',
                  description: 'The more you give the more you get',
                ),
                SizedBox(height: dimen_24.h),

                Text(
                  'What do you think drivers will like most about your parking?',
                  style: context.textTheme.bodyLarge,
                ),
                SizedBox(height: dimen_16.h),

                // Amenities Grid
                StateBuilder(
                  state: widget.viewModel.selectedAmenityIds,
                  builder: (context, _, __) {
                    final amenities = widget.viewModel.amenities;

                    return GridView.builder(
                      shrinkWrap: true,
                      // Let GridView take only needed space
                      physics: const NeverScrollableScrollPhysics(),
                      // Disable internal scrolling
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: dimen_16.w,
                        mainAxisSpacing: dimen_16.h,
                        childAspectRatio: 1.5, // Adjust based on your design
                      ),
                      itemCount: amenities.length,
                      itemBuilder: (context, index) {
                        final amenity = amenities[index];
                        return StateBuilder(
                          state: widget.viewModel.selectedAmenityIds,
                          builder: (context, _, __) {
                            final isSelected = widget.viewModel
                                .isAmenitySelected(amenity.id);
                            return FacilityItem(
                              title: amenity.name,
                              iconPath: amenity.icon.path,
                              isSelected: isSelected,
                              onTap: () {
                                widget.viewModel.toggleAmenitySelection(
                                  amenity.id,
                                );
                                widget.onSaveAmenitiesDraft?.call(
                                  widget.viewModel.selectedAmenities,
                                );
                              },
                            );
                          },
                        );
                      },
                    );
                  },
                ),
                SizedBox(height: dimen_24.h),

                // Accessibility Features Section
                Text(
                  'Select your parking accessibility features',
                  style: context.textTheme.bodyLarge,
                ),
                SizedBox(height: dimen_16.h),

                // Accessibility Features Grid
                StateBuilder(
                  state: widget.viewModel.selectedAccessibilityFeatureIds,
                  builder: (context, _, __) {
                    final accessibilityFeatures =
                        widget.viewModel.accessibilityFeatures;

                    return GridView.builder(
                      shrinkWrap: true,
                      // Let GridView take only needed space
                      physics: const NeverScrollableScrollPhysics(),
                      // Disable internal scrolling
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: dimen_16.w,
                        mainAxisSpacing: dimen_16.h,
                        childAspectRatio: 1.5, // Adjust based on your design
                      ),
                      itemCount: accessibilityFeatures.length,
                      itemBuilder: (context, index) {
                        final accessibilityFeature =
                            accessibilityFeatures[index];
                        return StateBuilder(
                          state:
                              widget.viewModel.selectedAccessibilityFeatureIds,
                          builder: (context, _, __) {
                            final isSelected = widget.viewModel
                                .isAccessibilityFeatureSelected(
                                  accessibilityFeature.id,
                                );
                            return FacilityItem(
                              title: accessibilityFeature.name,
                              iconPath: accessibilityFeature.icon.path,
                              isSelected: isSelected,
                              onTap: () {
                                widget.viewModel
                                    .toggleAccessibilityFeatureSelection(
                                      accessibilityFeature.id,
                                    );
                                widget.onSaveAccessibilityFeaturesDraft?.call(
                                  widget
                                      .viewModel
                                      .selectedAccessibilityFeatures,
                                );
                              },
                            );
                          },
                        );
                      },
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
    widget.onSaveAmenitiesDraft?.call(widget.viewModel.selectedAmenities);
    widget.onSaveAccessibilityFeaturesDraft?.call(
      widget.viewModel.selectedAccessibilityFeatures,
    );
    widget.onNext?.call();
  }
}
