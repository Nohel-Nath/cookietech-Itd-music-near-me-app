
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/domain/model/listing_availability.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/view_model/listing_availability_view_model.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/widgets/add_parking_step_header.dart';
import 'package:music_near_me/app/presentation/styles/colors.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ListingAvailabilityStep extends StatefulWidget {
  final ListingAvailabilityViewModel viewModel;
  final VoidCallback? onNext;
  final void Function(ListingAvailability availability)? onSave;

  const ListingAvailabilityStep({super.key, required this.viewModel, this.onNext, this.onSave});

  @override
  State<ListingAvailabilityStep> createState() => _ListingAvailabilityStepState();
}

class _ListingAvailabilityStepState extends State<ListingAvailabilityStep> {
  @override
  void initState() {
    super.initState();
    // Listen to validation signals
    widget.viewModel.nextSignal.addListener(_onValidateRequested);
  }

  @override
  void dispose() {
    widget.viewModel.nextSignal.removeListener(_onValidateRequested);
    super.dispose();
  }

  void _onValidateRequested() {
    _validateAndSubmit();
  }

  bool _validateAndSubmit() {
    // Always valid for finish step as per requirements
    widget.onSave?.call(widget.viewModel.currentAvailability);
    widget.onNext?.call();
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: dimen_8.h),

          const AddParkingStepHeader(
            title: 'Setup your parking Settings',
            description: 'You can change it any time later.',
          ),

          SizedBox(height: dimen_24.h),

          // 24/7 Availability Checkbox
          StateBuilder(
            state: widget.viewModel.is247Available,
            builder: (context, _, __) {
              return Container(
                padding: EdgeInsets.all(dimen_16.w),
                decoration: BoxDecoration(
                  color: context.color.surface,
                  borderRadius: BorderRadius.circular(dimen_12.r),
                  border: Border.all(
                    color: context.color.outline.withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    Checkbox(
                      value: widget.viewModel.is247AvailableValue,
                      onChanged: (value) {
                        widget.viewModel.toggle247Availability(value ?? false);
                      },
                      activeColor: context.color.primary,
                    ),
                    SizedBox(width: dimen_8.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Available 24/7',
                            style: context.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: context.color.onSurface,
                            ),
                          ),
                          SizedBox(height: dimen_4.h),
                          Text(
                            'Your parking will be available round the clock',
                            style: context.textTheme.bodySmall?.copyWith(
                              color: context.color.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),

          SizedBox(height: dimen_16.h),

          // Availability Section with Validation (only show when not 24/7)
          StateBuilder(
            state: widget.viewModel.is247Available,
            builder: (context, _, __) {
              if (widget.viewModel.is247AvailableValue) {
                return const SizedBox.shrink();
              }
              
              return StateBuilder(
                state: widget.viewModel.availability,
                builder: (context, _, __) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildAvailabilitySection(),

                      // Validation message - show immediately when times are invalid
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        child:
                            !widget.viewModel.hasValidTimeOrder
                                ? Padding(
                                  key: const ValueKey('error_message'),
                                  padding: EdgeInsets.only(top: dimen_16.h),
                                  child: Container(
                                    padding: EdgeInsets.all(dimen_12.w),
                                    decoration: BoxDecoration(
                                      color: context.color.error.withValues(alpha: 0.1),
                                      borderRadius: BorderRadius.circular(dimen_8.r),
                                      border: Border.all(
                                        color: context.color.error.withValues(alpha: 0.3),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.warning_amber_rounded,
                                          color: context.color.error,
                                          size: dimen_20.sp,
                                        ),
                                        SizedBox(width: dimen_8.w),
                                        Expanded(
                                          child: Text(
                                            widget.viewModel.timeValidationError ?? '',
                                            style: context.textTheme.bodySmall?.copyWith(
                                              color: context.color.error,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                                : const SizedBox.shrink(key: ValueKey('no_error')),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAvailabilitySection() {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: dimen_10.w).copyWith(top: dimen_20.h),
          decoration: BoxDecoration(
            color: grey,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(dimen_12.r),
              topRight: Radius.circular(dimen_12.r),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with clock icon on the right
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Set your parking availability',
                          style: context.textTheme.titleMedium?.copyWith(
                            color: context.color.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: dimen_4.h),
                        Text(
                          'This will restrict drivers to set there arriving and exit time',
                          style: context.textTheme.bodySmall?.copyWith(color: greyTextColor),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: dimen_12.w),
                  Icon(Icons.access_time_filled, color: context.color.primary, size: dimen_24.sp),
                ],
              ),
              SizedBox(height: dimen_16.h),
            ],
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: dimen_10.w,).copyWith(bottom: dimen_20.h, top:dimen_16.h),
          decoration: BoxDecoration(
            color: lightGrey,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(dimen_12.r),
              bottomRight: Radius.circular(dimen_12.r),
            ),
          ),
          child: // Time pickers
              Row(
            children: [
              // Start Time
              Expanded(
                child: _buildTimePicker(
                  label: 'Start Time',
                  time: widget.viewModel.startTimeFormatted,
                  onTap: () => _selectStartTime(),
                  hasError: !widget.viewModel.hasValidTimeOrder,
                ),
              ),
              SizedBox(width: dimen_16.w),
              // End Time
              Expanded(
                child: _buildTimePicker(
                  label: 'End Time',
                  time: widget.viewModel.endTimeFormatted,
                  onTap: () => _selectEndTime(),
                  hasError: !widget.viewModel.hasValidTimeOrder,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTimePicker({
    required String label,
    required String time,
    required VoidCallback onTap,
    bool hasError = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: context.textTheme.bodyMedium?.copyWith(
            color: hasError ? context.color.error : context.color.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: dimen_8.h),
        GestureDetector(
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: dimen_16.w, vertical: dimen_14.h),
            decoration: BoxDecoration(
              color: hasError ? context.color.error.withValues(alpha: 0.05) : Colors.white,
              border: Border.all(
                color: hasError ? context.color.error : context.color.primary.withValues(alpha: 0.3),
                width: hasError ? 1.5 : 1.5,
              ),
              borderRadius: BorderRadius.circular(12.r),
              boxShadow: hasError ? null : [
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
            child: Text(
              time,
              style: context.textTheme.titleMedium?.copyWith(
                color: hasError ? context.color.error : context.color.primary,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _selectStartTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: widget.viewModel.startTime,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            timePickerTheme: TimePickerThemeData(
              backgroundColor: Colors.white,
              hourMinuteTextColor: context.color.onSurface,
              dialHandColor: context.color.primary,
              dialBackgroundColor: lightGrey,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      widget.viewModel.updateStartTime(picked);
    }
  }

  Future<void> _selectEndTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: widget.viewModel.endTime,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            timePickerTheme: TimePickerThemeData(
              backgroundColor: Colors.white,
              hourMinuteTextColor: context.color.onSurface,
              dialHandColor: context.color.primary,
              dialBackgroundColor: lightGrey,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      widget.viewModel.updateEndTime(picked);
    }
  }
}
