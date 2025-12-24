import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/domain/model/parking_type.dart';
import 'package:music_near_me/app/domain/model/space_type.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/view_model/add_parking_stepper_view_model.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/view_model/add_parking_view_model.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/view_model/listing_availability_view_model.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/view_model/listing_description_view_model.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/view_model/listing_facilities_view_model.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/view_model/listing_images_view_model.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/view_model/listing_location_view_model.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/view_model/listing_spaces_view_model.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/view_model/listing_tags_view_model.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/widgets/listing_availability_step.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/widgets/listing_description_step.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/widgets/listing_facilities_step.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/widgets/listing_images_step.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/widgets/listing_location_step.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/widgets/listing_spaces_step.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/widgets/listing_success_dialog.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/widgets/listing_tags_step.dart';
import 'package:music_near_me/app/presentation/shared/widget/exit_confirmation_dialog.dart';
import 'package:music_near_me/app/presentation/shared/widget/primary_button.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/presentation/styles/colors.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';

import '../../../domain/entities/place_entity.dart';

class AddParkingScreen extends StatefulWidget {
  final ParkingType parkingType;
  final Listing? listing; // Optional listing for edit mode

  const AddParkingScreen({
    required this.parkingType, 
    this.listing, // For edit mode
    super.key,
  });

  @override
  State<AddParkingScreen> createState() => _AddParkingScreenState();
}

class _AddParkingScreenState extends ScreenState<AddParkingScreen> {
  final int _totalSteps = 7;
  late final viewModel = factoryViewModel(() => AddParkingViewModel());
  late final _stepperViewModel = factoryViewModel(
    () => AddParkingStepperViewModel(totalSteps: _totalSteps),
  );

  late final PageController _pageController = PageController();

  // Inputs are managed by each step widget

  late final ListingLocationViewModel listingLocationViewModel = factoryViewModel(
    () => ListingLocationViewModel(),
  );
  late final ListingDescriptionViewModel listingDescriptionViewModel = factoryViewModel(
    () => ListingDescriptionViewModel(),
  );

  late final listingFacilitiesViewModel = factoryViewModel(() => ListingFacilitiesViewModel());
  late final listingSpacesViewModel = factoryViewModel(() => ListingSpacesViewModel());
  late final listingImagesViewModel = factoryViewModel(() => ListingImagesViewModel());
  late final listingTagsViewModel = factoryViewModel(() => ListingTagsViewModel());
  late final listingAvailabilityViewModel = factoryViewModel(() => ListingAvailabilityViewModel());

  @override
  void initState() {
    super.initState();
    
    // Set the parking type
    viewModel.setParkingType(widget.parkingType);
    
    // Pre-populate form fields if editing an existing listing
    if (widget.listing != null) {
      _prePopulateFormFields();
    }
  }

  void _prePopulateFormFields() {
    // Set the editing listing ID
    viewModel.setEditingListingId(widget.listing!.id);
    
    // Pre-populate location (but don't populate search field)
    final placeEntity = PlaceEntity(
      placeId: widget.listing!.id, // Use listing ID as place ID
      name: widget.listing!.title,
      addressLine1: widget.listing!.addressLine1,
      addressLine2: widget.listing!.addressLine2,
      city: widget.listing!.city,
      state: widget.listing!.state,
      postalCode: widget.listing!.postalCode,
      country: widget.listing!.country,
      lat: widget.listing!.latitude,
      lng: widget.listing!.longitude,
    );
    // Set the selected place directly for the location card display
    listingLocationViewModel.setSelectedPlaceForDisplay(placeEntity);
    
    // Pre-populate description (these are local, no API dependency)
    listingDescriptionViewModel.updateTitle(widget.listing!.title);
    listingDescriptionViewModel.updateDescription(widget.listing!.description);
    
    // Pre-populate spaces (depends on API call)
    // Convert string space type to enum
    final spaceType = _getSpaceTypeFromString(widget.listing!.spaceType);
    
    // Set space type
    listingSpacesViewModel.selectSpaceType(spaceType);
    
    // Set capacity and pricing
    listingSpacesViewModel.updateCapacity(widget.listing!.totalSpaces);
    listingSpacesViewModel.updateHourlyPrice(widget.listing!.hourlyRate);
    listingSpacesViewModel.updateDailyPrice(widget.listing!.dailyRate);
    listingSpacesViewModel.updateWeeklyPrice(widget.listing!.weeklyRate);
    listingSpacesViewModel.updateMonthlyPrice(widget.listing!.monthlyRate);
    
    // Pre-populate availability
    if (!widget.listing!.is247Available) {
      final startTime = _parseTimeString(widget.listing!.defaultAvailabilityStartTime);
      final endTime = _parseTimeString(widget.listing!.defaultAvailabilityEndTime);
      if (startTime != null && endTime != null) {
        listingAvailabilityViewModel.updateStartTime(startTime);
        listingAvailabilityViewModel.updateEndTime(endTime);
      }
    }
    
    // Set 24/7 availability
    listingAvailabilityViewModel.toggle247Availability(widget.listing!.is247Available);
    
    // Set pre-populated IDs for API-dependent fields
    // These will be handled when the respective API data arrives
    final amenityIds = widget.listing!.amenities.map((a) => a.id).toList();
    listingFacilitiesViewModel.setPrePopulatedAmenityIds(amenityIds);
    
    final accessibilityFeatureIds = widget.listing!.accessibilityFeatures.map((a) => a.id).toList();
    listingFacilitiesViewModel.setPrePopulatedAccessibilityFeatureIds(accessibilityFeatureIds);
    
    final vehicleTypeIds = widget.listing!.vehicleTypes.map((v) => v.id).toList();
    listingSpacesViewModel.setPrePopulatedVehicleTypeIds(vehicleTypeIds);
    
    final tagIds = widget.listing!.tags.map((t) => t.id).toList();
    listingTagsViewModel.setPrePopulatedTagIds(tagIds);
    
    // Set pre-populated image URLs
    final imageUrls = widget.listing!.images;
    listingImagesViewModel.setPrePopulatedImageUrls(imageUrls);
  }

  SpaceType _getSpaceTypeFromString(String spaceType) {
    switch (spaceType.toUpperCase()) {
      case 'COMPACT':
        return SpaceType.compact;
      case 'LARGE':
        return SpaceType.large;
      case 'STANDARD':
      default:
        return SpaceType.standard;
    }
  }

  TimeOfDay? _parseTimeString(String timeString) {
    try {
      final parts = timeString.split(':');
      if (parts.length >= 2) {
        final hour = int.parse(parts[0]);
        final minute = int.parse(parts[1]);
        return TimeOfDay(hour: hour, minute: minute);
      }
    } catch (e) {
      // Return null if parsing fails
    }
    return null;
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  List<Widget> get _steps => [
    ListingLocationStep(
      viewModel: listingLocationViewModel,
      onLocationSelected: (place) => viewModel.setLocation(place),
      onNext: _goNext,
    ),
    ListingFacilitiesStep(
      viewModel: listingFacilitiesViewModel,
      onNext: _goNext,
      onSaveAmenitiesDraft: (values) {
        viewModel.setAmenities(values);
      },
      onSaveAccessibilityFeaturesDraft: (values) {
        viewModel.setAccessibilityFeatures(values);
      },
    ),
    ListingSpacesStep(
      viewModel: listingSpacesViewModel,
      parentViewModel: viewModel,
      onNext: _goNext,
      onSave: (listingSpace) {
        viewModel.setListingSpace(listingSpace);
      },
    ),
    ListingDescriptionStep(
      viewModel: listingDescriptionViewModel,
      parentViewModel: viewModel,
      onSave: (title, description) {
        viewModel.setTitle(title);
        viewModel.setDescription(description);
      },
      onNext: _goNext,
    ),
    ListingImagesStep(
      viewModel: listingImagesViewModel,
      onNext: _goNext,
      onSave: (images) {
        // Pass both File images and pre-populated URLs
        final prePopulatedUrls = listingImagesViewModel.prePopulatedImageUrls;
        viewModel.setImagesWithUrls(images, prePopulatedUrls);
      },
    ),
    ListingTagsStep(
      viewModel: listingTagsViewModel,
      onNext: _goNext,
      onSave: (tagIds) {
        viewModel.setTags(tagIds);
      },
    ),
    ListingAvailabilityStep(
      viewModel: listingAvailabilityViewModel,
      onNext: _goNext,
      onSave: (availability) {
        viewModel.setAvailability(availability);
      },
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          _showExitConfirmationDialog(context);
        }
      },
      child: Scaffold(
      backgroundColor: context.color.surface,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Column(
          children: [
            // Back button only (no title)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: dimen_20.w, vertical: dimen_8.h),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => _showExitConfirmationDialog(context),
                    child: Container(
                      width: 40.w,
                      height: 40.h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: context.color.primary.withValues(alpha: 0.3),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: context.color.primary.withValues(alpha: 0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                          BoxShadow(
                            color: context.color.primary.withValues(alpha: 0.05),
                            blurRadius: 16,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.arrow_back,
                        color: context.color.primary,
                        size: 20.sp,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: dimen_20.w),
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _steps.length,
                  physics: const NeverScrollableScrollPhysics(),
                  onPageChanged: (index) => _stepperViewModel.goToStep(index),
                  itemBuilder: (context, index) => _steps[index],
                ),
              ),
            ),

            // Bottom progress + actions
            Padding(
              padding: EdgeInsets.only(
                left: dimen_24.w,
                right: dimen_24.w,
                bottom: dimen_20.h + MediaQuery.of(context).padding.bottom,
                top: dimen_12.h,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Step text + progress
                  MultiStateBuilder(
                    states: [_stepperViewModel.currentStep],
                    builder: (context, _, __) {
                      final currentIndex = _stepperViewModel.currentStep.value;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              Text(
                                'Step ${currentIndex + 1} of $_totalSteps',
                                style: context.textTheme.titleSmall?.copyWith(color: darkGrey),
                              ),
                              const Spacer(),
                            ],
                          ),
                          SizedBox(height: dimen_8.h),
                          _buildStepProgressIndicators(currentIndex),
                        ],
                      );
                    },
                  ),
                  SizedBox(height: dimen_16.h),
                  MultiStateBuilder(
                    states: [
                      _stepperViewModel.currentStep,
                      listingLocationViewModel.selectedPlaceState,
                      listingFacilitiesViewModel.selectedAmenityIds,
                      listingImagesViewModel.imagesState,
                      listingTagsViewModel.selectedTagsState,
                      listingAvailabilityViewModel.availability,
                      viewModel.createListingCommand,
                    ],
                    builder: (context, _, __) {
                      final currentIndex = _stepperViewModel.currentStep.value;
                      final isFirst = currentIndex == 0;
                      final isLast = currentIndex == _totalSteps - 1;
                      final isCreatingListing = viewModel.createListingCommand.isLoading;
                      
                      return Row(
                        children: [
                          // Back
                          TextButton(
                            onPressed:
                                isFirst
                                    ? () => _showExitConfirmationDialog(context)
                                    : () {
                                      _stepperViewModel.previousStep();
                                      _pageController.previousPage(
                                        duration: const Duration(milliseconds: 200),
                                        curve: Curves.easeInOut,
                                      );
                                    },
                            child: Text(
                              'Back',
                              style: context.textTheme.titleMedium?.copyWith(
                                color: isFirst ? context.color.onSurfaceVariant.withValues(alpha: 0.6) : context.color.primary,
                                fontWeight: FontWeight.w600,
                                decoration: isFirst ? null : TextDecoration.underline,
                                decorationColor: isFirst ? null : context.color.primary,
                              ),
                            ),
                          ),
                          const Spacer(),
                          // Next
                          SizedBox(
                            width: 140.w,
                            child: PrimaryButton(
                              text: isLast 
                                  ? (isCreatingListing 
                                      ? 'Creating...' 
                                      : (widget.listing != null ? 'Update' : 'Finish'))
                                  : 'Next',
                              enabled: enableNext() && !isCreatingListing,
                              onPressed: () {
                                if (currentIndex == 0) {
                                  // Signal the step to validate via its view model mixin
                                  listingLocationViewModel.requestValidate();
                                }  else if (currentIndex == 1) {
                                  // Ensure at least one amenity is selected
                                  listingFacilitiesViewModel.requestValidate();
                                } else if (currentIndex == 2) {
                                  // Validate listing spaces
                                  listingSpacesViewModel.requestValidate();
                                } else if (currentIndex == 3) {
                                  // Signal the step to validate via its view model mixin
                                  listingDescriptionViewModel.requestValidate();
                                } else if (currentIndex == 4) {
                                  // Validate images
                                  listingImagesViewModel.requestValidate();
                                } else if (currentIndex == 5) {
                                  // Validate tags
                                  listingTagsViewModel.requestValidate();
                                } else if (currentIndex == 6) {
                                  // Finish step - create listing
                                  listingAvailabilityViewModel.requestValidate();
                                  // Execute create listing command
                                  viewModel.createListingCommand.execute(
                                    onSuccess: (value) {
                                      hideLoading();
                                      // Show success dialog instead of just popping
                                      ListingSuccessDialog.show(
                                        context,
                                        onContinue: () {
                                          Navigator.of(context).pop(); // Close dialog
                                          context.pop(true); // Return to previous screen
                                        },
                                      );
                                    },
                                    onError: onError,
                                    onLoading: (isLoading) {
                                      if (isLoading) {
                                        showLoading(lottieAsset: AppAssets.jsonParkSightLoader);
                                      } else {
                                        hideLoading();
                                      }
                                    },
                                  );
                                }
                              },
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }

  bool enableNext() {
    final currentIndex = _stepperViewModel.currentStep.value;
    final isLastStep = currentIndex == _totalSteps - 1;

    // Always enable finish button for last step as per requirements
    if (isLastStep) {
      return true;
    }

    final hasLocation = listingLocationViewModel.isValid;
    final hasSelectedAmenities = listingFacilitiesViewModel.hasSelectedAmenities;
    // final hasValidListingSpace = listingSpacesViewModel.isValid;
    final hasValidImages = listingImagesViewModel.isValid;
    final hasValidTags = listingTagsViewModel.isValid;

    // Enable logic per step
    bool nextEnabled = true;
    if (currentIndex == 0) {
      nextEnabled = hasLocation;
    } else if (currentIndex == 1) {
      nextEnabled = hasSelectedAmenities; // Require at least one amenity
    } else if (currentIndex == 4) {
      nextEnabled = hasValidImages; // Require minimum images
    } else if (currentIndex == 5) {
      nextEnabled = hasValidTags; // Require minimum tags
    }

    return nextEnabled;
  }

  void _goNext() {
    _pageController.nextPage(duration: const Duration(milliseconds: 250), curve: Curves.easeInOut);
    _stepperViewModel.nextStep();
  }

  Widget _buildStepProgressIndicators(int currentIndex) {
    return Row(
      children: List.generate(_totalSteps, (index) {
        final isCompleted = index < currentIndex;
        final isCurrent = index == currentIndex;

        return Expanded(
          child: Row(
            children: [
              Expanded(
                child: Container(
                  height: 4.h,
                  decoration: BoxDecoration(
                    color:
                        isCompleted || isCurrent
                            ? context.color.primary
                            : context.color.outline.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              if (index < _totalSteps - 1) SizedBox(width: 4.w), // Gap between indicators
            ],
          ),
        );
      }),
    );
  }

  void _showExitConfirmationDialog(BuildContext context) async {
    await ExitConfirmationDialog.show(
      context,
      onConfirm: () {
        Navigator.of(context).pop(true);
        if (mounted) {
          context.pop();
        }
      },
      onCancel: () {
        Navigator.of(context).pop(false);
      },
    );
  }
}
