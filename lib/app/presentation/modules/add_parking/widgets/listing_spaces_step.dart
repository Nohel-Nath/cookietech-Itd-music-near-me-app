
import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/domain/model/listing_space.dart';
import 'package:music_near_me/app/domain/model/space_type.dart';
import 'package:music_near_me/app/domain/model/vehicle_type.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/view_model/listing_spaces_view_model.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/view_model/add_parking_view_model.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/widgets/add_parking_step_header.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_text_field.dart';
import 'package:music_near_me/app/presentation/shared/widget/drop_down_text_field.dart';
import 'package:music_near_me/app/presentation/shared/widget/ai_pricing_button.dart';
import 'package:music_near_me/app/presentation/shared/widget/removable_chip.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/presentation/styles/colors.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ListingSpacesStep extends StatefulWidget {
  final ListingSpacesViewModel viewModel;
  final VoidCallback? onNext;
  final void Function(ListingSpace listingSpace)? onSave;
  final AddParkingViewModel? parentViewModel;

  const ListingSpacesStep({
    required this.viewModel,
    this.onNext,
    this.onSave,
    this.parentViewModel,
    super.key,
  });

  @override
  State<ListingSpacesStep> createState() => _ListingSpacesStepState();
}

class _ListingSpacesStepState extends ScreenState<ListingSpacesStep> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _showValidation = false; // Track whether to show validation messages

  // Controllers for pricing fields
  late final TextEditingController _capacityController;
  late final TextEditingController _hourlyController;
  late final TextEditingController _dailyController;
  late final TextEditingController _weeklyController;
  late final TextEditingController _monthlyController;

  @override
  void initState() {
    super.initState();

    // Initialize controllers
    _capacityController = TextEditingController(
      text: widget.viewModel.capacity.toString(),
    );
    _hourlyController = TextEditingController(
      text:
          widget.viewModel.hourlyPrice > 0
              ? widget.viewModel.hourlyPrice.toString()
              : '',
    );
    _dailyController = TextEditingController(
      text:
          widget.viewModel.dailyPrice > 0
              ? widget.viewModel.dailyPrice.toString()
              : '',
    );
    _weeklyController = TextEditingController(
      text:
          widget.viewModel.weeklyPrice > 0
              ? widget.viewModel.weeklyPrice.toString()
              : '',
    );
    _monthlyController = TextEditingController(
      text:
          widget.viewModel.monthlyPrice > 0
              ? widget.viewModel.monthlyPrice.toString()
              : '',
    );

    // Listen to validation signals
    widget.viewModel.nextSignal.addListener(_onValidateRequested);
  }

  @override
  void dispose() {
    widget.viewModel.nextSignal.removeListener(_onValidateRequested);
    _capacityController.dispose();
    _hourlyController.dispose();
    _dailyController.dispose();
    _weeklyController.dispose();
    _monthlyController.dispose();
    super.dispose();
  }

  void _onValidateRequested() {
    setState(() {
      _showValidation = true;
    });
    _validateAndSubmit();
  }

  bool _validateAndSubmit() {
    final isValid = _formKey.currentState?.validate() ?? false;
    if (isValid && widget.viewModel.isValid) {
      widget.onSave?.call(widget.viewModel.currentListingSpace);
      widget.onNext?.call();
      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: dimen_8.h),

            const AddParkingStepHeader(
              title: 'How many space do you have?',
              description:
                  'Add one or more parking spot available in your space.',
            ),

            SizedBox(height: dimen_24.h),

            // Space Type Dropdown
            _buildSpaceTypeSection(),

            SizedBox(height: dimen_24.h),

            // Vehicle Types Dropdown + Chips
            _buildVehicleTypesSection(),

            SizedBox(height: dimen_24.h),

            // Capacity
            _buildCapacitySection(),

            SizedBox(height: dimen_24.h),

            // Pricing Section
            _buildPricingSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildSpaceTypeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Space Type',
          style: context.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: dimen_8.h),
        StateBuilder(
          state: widget.viewModel.listingSpace,
          builder: (context, _, __) {
            final selectedSpaceType = widget.viewModel.selectedSpaceType;
            return DropDownTextField<SpaceType>(
              hintText: 'Select',
              value:
                  selectedSpaceType == SpaceType.none
                      ? null
                      : selectedSpaceType,
              items:
                  SpaceType.values.where((type) => type != SpaceType.none).map((
                    spaceType,
                  ) {
                    return DropdownMenuItem<SpaceType>(
                      value: spaceType,
                      child: Text(_getSpaceTypeDisplayName(spaceType)),
                    );
                  }).toList(),
              onChanged: (SpaceType? value) {
                if (value != null) {
                  widget.viewModel.selectSpaceType(value);
                }
              },
              validator: (value) {
                if (!_showValidation) return null;
                if (value == null) {
                  return 'Please select a space type';
                }
                return null;
              },
            );
          },
        ),
      ],
    );
  }

  Widget _buildVehicleTypesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Vehicle types',
          style: context.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: dimen_8.h),

        // Vehicle Type Dropdown - Only rebuild when vehicle types or listing space changes
        MultiStateBuilder(
          states: [
            widget.viewModel.listingSpace,
            widget.viewModel.vehicleTypesState,
          ],
          builder: (context, _, __) {
            final selectedIds =
                widget.viewModel.selectedVehicleTypes
                    .map((vt) => vt.id)
                    .toSet();

            // Remove duplicates by ID and filter out already selected ones
            final Map<String, VehicleType> uniqueTypes = {};
            for (final vehicleType in widget.viewModel.vehicleTypes) {
              if (!selectedIds.contains(vehicleType.id)) {
                uniqueTypes[vehicleType.id] = vehicleType;
              }
            }
            final availableTypes = uniqueTypes.values.toList();

            return DropDownTextField<String>(
              key: ValueKey('vehicle_types_${selectedIds.length}'),
              // Force rebuild when selection changes
              hintText:
                  widget.viewModel.selectedVehicleTypes.isEmpty
                      ? 'Sedans'
                      : 'Add more vehicle types',
              value: null,
              // Always null to show hint
              items:
                  availableTypes.map((vehicleType) {
                    return DropdownMenuItem<String>(
                      value: vehicleType.id,
                      child: Text(vehicleType.name),
                    );
                  }).toList(),
              onChanged: (String? selectedId) {
                if (selectedId != null) {
                  final vehicleType = uniqueTypes[selectedId];
                  if (vehicleType != null) {
                    widget.viewModel.addVehicleType(vehicleType);
                  }
                }
              },
            );
          },
        ),

        SizedBox(height: dimen_12.h),

        // Selected Vehicle Types as Chips and Validation - Combined to reduce rebuilds
        StateBuilder(
          state: widget.viewModel.listingSpace,
          builder: (context, _, __) {
            final selectedTypes = widget.viewModel.selectedVehicleTypes;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Chips section
                if (selectedTypes.isNotEmpty)
                  CustomPaint(
                    painter: DashedBorderPainter(
                      color: grey,
                      strokeWidth: 1.5,
                      dashLength: 5.0,
                      dashSpace: 3.0,
                      borderRadius: dimen_8.r,
                    ),
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(dimen_16.w),
                      child: Wrap(
                        spacing: dimen_8.w,
                        runSpacing: dimen_8.h,
                        children:
                            selectedTypes.map((vehicleType) {
                              return RemovableChip(
                                label: vehicleType.name,
                                backgroundColor: context.color.primary
                                    .withValues(alpha: 0.1),
                                textColor: greyTextColor,
                                borderColor: context.color.primary,
                                onRemove:
                                    () => widget.viewModel.removeVehicleType(
                                      vehicleType,
                                    ),
                              );
                            }).toList(),
                      ),
                    ),
                  ),

                // Validation message
                if (_showValidation && selectedTypes.isEmpty)
                  Padding(
                    padding: EdgeInsets.only(top: dimen_4.h),
                    child: Text(
                      'Please select at least one vehicle type',
                      style: context.textTheme.labelSmall?.copyWith(
                        color: context.color.error,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildCapacitySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'No of capacity available',
          style: context.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: dimen_8.h),
        CustomFormField(
          controller: _capacityController,
          keyboardType: TextInputType.number,
          // inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          onChanged: (value) {
            final capacity = int.tryParse(value) ?? 0;
            widget.viewModel.updateCapacity(capacity);
          },
          validator: (value) {
            if (!_showValidation) return null;
            if (value == null || value.trim().isEmpty) {
              return 'Capacity is required';
            }
            final capacity = int.tryParse(value) ?? 0;
            if (capacity <= 0) {
              return 'Please enter a valid capacity';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildPricingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Set pricing to your space:',
          style: context.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: dimen_16.h),

        // AI Pricing Section
        _buildAIPricingSection(),

        SizedBox(height: dimen_24.h),

        // Manual Pricing Fields
        _buildManualPricingFields(),
      ],
    );
  }

  Widget _buildAIPricingSection() {
    return AIPricingButton(
      title: 'AI Pricing',
      description: 'Parksight Ai will recommend best price for your space.',
      onPressed: () {
        _setAiPricingContextAndGenerate();
        _updatePricingControllers();
      },
    );
  }

  void _setAiPricingContextAndGenerate() {
    if (widget.parentViewModel != null) {
      final parentData = widget.parentViewModel!.addParking;
      final location = parentData.parkingLocation;

      if (location != null) {
        // Set comprehensive context from parent view model
        widget.viewModel.setAiPricingContext(
          locationContext: location.addressLine1 ?? '',
          addressLine2: location.addressLine2 ?? '',
          city: location.city ?? '',
          state: location.state ?? '',
          postalCode: location.postalCode ?? '',
          country: location.country ?? 'US',
          latitude: location.lat ?? 0.0,
          longitude: location.lng ?? 0.0,
          neighborhoodType: _determineNeighborhoodType(location),
          parkingType:
              parentData.parkingType?.name.toUpperCase() ?? 'UNCOVERED',
          amenityIds: parentData.amenities,
          accessibilityFeatureIds: parentData.accessibilityFeatures,
          locationTags: parentData.tags,
          totalSpaces: widget.viewModel.capacity,
          is247: parentData.availability?.is247Available ?? false,
        );
      }
    }

    // Generate AI pricing with context
    widget.viewModel.generateAiPricingCommand.execute(
      onLoading: (loading) {
        if (loading) {
          showLoading(lottieAsset: AppAssets.jsonParkSightLoader);
        } else {
          hideLoading();
        }
      },
      onError: onError,
      onSuccess: (value) {
        _hourlyController.text = '${value.hourlyRate}';
        _monthlyController.text = '${value.monthlyRate}';
        _dailyController.text = '${value.dailyRate}';
        _weeklyController.text = '${value.weeklyRate}';
        widget.viewModel.updateHourlyPrice(value.hourlyRate);
        widget.viewModel.updateDailyPrice(value.dailyRate);
        widget.viewModel.updateMonthlyPrice(value.monthlyRate);
        widget.viewModel.updateWeeklyPrice(value.weeklyRate);
      },
    );
  }

  String _determineNeighborhoodType(dynamic location) {
    // Simple logic to determine neighborhood type
    // In a real app, this could be more sophisticated
    final tags = widget.parentViewModel?.addParking.tags ?? [];
    if (tags.contains('Downtown') || tags.contains('Commercial')) {
      return 'Commercial';
    } else if (tags.contains('Residential')) {
      return 'Residential';
    } else {
      return 'Mixed';
    }
  }

  Widget _buildManualPricingFields() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hourly',
                    style: context.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: dimen_8.h),
                  CustomFormField(
                    controller: _hourlyController,
                    keyboardType: TextInputType.number,
                    hintText: '\$',
                    onChanged: (value) {
                      final price = double.tryParse(value) ?? 0.0;
                      widget.viewModel.updateHourlyPrice(price);
                    },
                    validator: (value) {
                      if (!_showValidation) return null;
                      if (value == null || value.trim().isEmpty) {
                        return 'Hourly price is required';
                      }
                      final price = double.tryParse(value);
                      if (price == null || price < 0) {
                        return 'Please enter a valid hourly price';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
            SizedBox(width: dimen_16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Daily',
                    style: context.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: dimen_8.h),
                  CustomFormField(
                    controller: _dailyController,
                    keyboardType: TextInputType.number,
                    hintText: '\$',
                    onChanged: (value) {
                      final price = double.tryParse(value) ?? 0.0;
                      widget.viewModel.updateDailyPrice(price);
                    },
                    validator: (value) {
                      if (!_showValidation) return null;
                      if (value == null || value.trim().isEmpty) {
                        return 'Daily price is required';
                      }
                      final price = double.tryParse(value);
                      if (price == null || price < 0) {
                        return 'Please enter a valid daily price';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: dimen_16.h),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Weekly',
                    style: context.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: dimen_8.h),
                  CustomFormField(
                    controller: _weeklyController,
                    keyboardType: TextInputType.number,
                    hintText: '\$',
                    onChanged: (value) {
                      final price = double.tryParse(value) ?? 0.0;
                      widget.viewModel.updateWeeklyPrice(price);
                    },
                    validator: (value) {
                      if (!_showValidation) return null;
                      if (value == null || value.trim().isEmpty) {
                        return 'Weekly price is required';
                      }
                      final price = double.tryParse(value);
                      if (price == null || price < 0) {
                        return 'Please enter a valid weekly price';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
            SizedBox(width: dimen_16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Monthly',
                    style: context.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: dimen_8.h),
                  CustomFormField(
                    controller: _monthlyController,
                    keyboardType: TextInputType.number,
                    hintText: '\$',
                    onChanged: (value) {
                      final price = double.tryParse(value) ?? 0.0;
                      widget.viewModel.updateMonthlyPrice(price);
                    },
                    validator: (value) {
                      if (!_showValidation) return null;
                      if (value == null || value.trim().isEmpty) {
                        return 'Monthly price is required';
                      }
                      final price = double.tryParse(value);
                      if (price == null || price < 0) {
                        return 'Please enter a valid monthly price';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _updatePricingControllers() {
    _hourlyController.text =
        widget.viewModel.hourlyPrice > 0
            ? widget.viewModel.hourlyPrice.toString()
            : '';
    _dailyController.text =
        widget.viewModel.dailyPrice > 0
            ? widget.viewModel.dailyPrice.toString()
            : '';
    _weeklyController.text =
        widget.viewModel.weeklyPrice > 0
            ? widget.viewModel.weeklyPrice.toString()
            : '';
    _monthlyController.text =
        widget.viewModel.monthlyPrice > 0
            ? widget.viewModel.monthlyPrice.toString()
            : '';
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
}

class DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double dashLength;
  final double dashSpace;
  final double borderRadius;

  DashedBorderPainter({
    required this.color,
    required this.strokeWidth,
    required this.dashLength,
    required this.dashSpace,
    required this.borderRadius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = color
          ..strokeWidth = strokeWidth
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round;

    final halfStroke = strokeWidth / 2;
    final rect = Rect.fromLTWH(
      halfStroke,
      halfStroke,
      size.width - strokeWidth,
      size.height - strokeWidth,
    );

    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(borderRadius));
    final path = Path()..addRRect(rrect);

    _drawDashedPath(canvas, path, paint);
  }

  void _drawDashedPath(Canvas canvas, Path path, Paint paint) {
    final pathMetrics = path.computeMetrics();
    for (final pathMetric in pathMetrics) {
      double distance = 0.0;
      while (distance < pathMetric.length) {
        final nextDistance = distance + dashLength;
        final segment = pathMetric.extractPath(
          distance,
          nextDistance > pathMetric.length ? pathMetric.length : nextDistance,
        );
        canvas.drawPath(segment, paint);
        distance = nextDistance + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return oldDelegate is DashedBorderPainter &&
        (oldDelegate.color != color ||
            oldDelegate.strokeWidth != strokeWidth ||
            oldDelegate.dashLength != dashLength ||
            oldDelegate.dashSpace != dashSpace ||
            oldDelegate.borderRadius != borderRadius);
  }
}
