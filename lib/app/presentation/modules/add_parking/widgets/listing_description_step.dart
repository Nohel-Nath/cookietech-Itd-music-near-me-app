
import 'package:music_near_me/app/presentation/modules/add_parking/widgets/add_parking_step_header.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_text_field.dart';
import 'package:music_near_me/app/presentation/shared/widget/ai_pricing_button.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/utlis/field_validators.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/view_model/listing_description_view_model.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/view_model/add_parking_view_model.dart';
import 'package:music_near_me/app/domain/use_case/generate_ai_content_use_case.dart';
import 'package:music_near_me/app/core/base/screen_state.dart';

class ListingDescriptionStep extends StatefulWidget {
  final ListingDescriptionViewModel viewModel;
  final VoidCallback? onNext; // parent callback to move next & persist
  final void Function(String? title, String? description)?
  onSave; // update AddParkingViewModel only on save
  final AddParkingViewModel?
  parentViewModel; // For accessing location and other data

  const ListingDescriptionStep({
    super.key,
    required this.viewModel,
    this.onNext,
    this.onSave,
    this.parentViewModel,
  });

  @override
  State<ListingDescriptionStep> createState() => _ListingDescriptionStepState();
}

class _ListingDescriptionStepState extends ScreenState<ListingDescriptionStep> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();

  @override
  void initState() {
    super.initState();
    widget.viewModel.nextSignal.addListener(_validationActionListener);

    // Initialize controllers with ViewModel values
    _titleController.text = widget.viewModel.title;
    _descController.text = widget.viewModel.description;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    widget.viewModel.nextSignal.removeListener(_validationActionListener);
    super.dispose();
  }

  void _validationActionListener() {
    WidgetsBinding.instance.addPostFrameCallback((_) => _validateAndSubmit());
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
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: dimen_8.h),

                  const AddParkingStepHeader(
                    title: 'Describe your Parking',
                    description:
                        'Short titles are easy to remember and brief description works better. Have fun, You can change these anytime.',
                  ),
                  SizedBox(height: dimen_24.h),

                  // AI Content Generation Section
                  _buildAiContentSection(),

                  SizedBox(height: dimen_24.h),

                  // Title label and field
                  Text(
                    'Title',
                    style: context.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: dimen_8.h),
                  CustomFormField(
                    textInputAction: TextInputAction.next,
                    validator: FieldValidators.required(),
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    controller: _titleController,
                    onChanged: (v) => widget.viewModel.updateTitle(v),
                  ),

                  SizedBox(height: dimen_24.h),

                  // Description label and field (multi-line)
                  Text(
                    'Description',
                    style: context.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: dimen_8.h),
                  CustomFormField(
                    maxLines: 12,
                    minLines: 10,
                    keyboardType: TextInputType.multiline,
                    textInputAction: TextInputAction.newline,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: FieldValidators.minLength(10),
                    controller: _descController,
                    onChanged: (v) => widget.viewModel.updateDescription(v),
                  ),
                  SizedBox(height: dimen_24.h),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // Public API for parent to trigger validation if needed
  bool _validateAndSubmit() {
    final isValid = _formKey.currentState?.validate() ?? false;
    if (isValid) {
      // Save to AddParkingViewModel only when validated
      widget.onSave?.call(
        widget.viewModel.currentTitle,
        widget.viewModel.currentDescription,
      );
      widget.onNext?.call();
    }
    return isValid;
  }

  Widget _buildAiContentSection() {
    return AIPricingButton(
      title: 'AI Content Generation',
      description:
          'Let ParkSight AI generate an attractive title and description for your parking space.',
      onPressed: () {
        _generateAiContent();
      },
    );
  }

  void _generateAiContent() {
    if (widget.parentViewModel != null) {
      final parentData = widget.parentViewModel!.addParking;
      final location = parentData.parkingLocation;

      if (location != null) {
        // Set comprehensive context from parent view model
        final params = GenerateAiContentParams(
          location: location.addressLine1 ?? '',
          addressLine2: location.addressLine2 ?? '',
          city: location.city ?? '',
          state: location.state ?? '',
          postalCode: location.postalCode ?? '',
          country: location.country ?? 'US',
          latitude: location.lat ?? 0.0,
          longitude: location.lng ?? 0.0,
          neighborhoodType: _determineNeighborhoodType(location),
          spaceType: 'STANDARD',
          // Default value
          parkingType:
              parentData.parkingType?.name.toUpperCase() ?? 'UNCOVERED',
          amenities: parentData.amenities,
          accessibilityFeatures: parentData.accessibilityFeatures,
          locationTags: parentData.tags,
          totalSpaces: 1,
          // Default for single space
          is247: parentData.availability?.is247Available ?? false,
        );

        widget.viewModel.setParam(params);

        // Generate AI content with context
        widget.viewModel.generateAiContentCommand.execute(
          onLoading: (loading) {
            if (loading) {
              showLoading(lottieAsset: AppAssets.jsonParkSightLoader);
            } else {
              hideLoading();
            }
          },
          onError: onError,
          onSuccess: (aiSuggestion) {
            // Update controllers with AI generated content
            _titleController.text = aiSuggestion.title;
            _descController.text = aiSuggestion.description;

            // Update ViewModel
            widget.viewModel.applyAiSuggestion(aiSuggestion);
          },
        );
      }
    }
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
}
