
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/domain/model/listing_availability.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/view_model/step_flow_mixin.dart';
import 'package:flutter/material.dart';

class ListingAvailabilityViewModel extends ViewModel with StepFlowMixin {
  // Parking availability state
  final MutableState<ListingAvailability> _availability = MutableState<ListingAvailability>(
    initialValue: const ListingAvailability.defaultAvailability(),
  );
  MutableState<ListingAvailability> get availability => _availability;

  // 24/7 availability state
  final MutableState<bool> _is247Available = MutableState<bool>(initialValue: false);
  MutableState<bool> get is247Available => _is247Available;

  // Convenient getters for UI
  TimeOfDay get startTime => _availability.value.startTime;
  TimeOfDay get endTime => _availability.value.endTime;
  String get startTimeFormatted => _availability.value.startTimeFormatted;
  String get endTimeFormatted => _availability.value.endTimeFormatted;
  bool get is247AvailableValue => _is247Available.value;

  // Validation (finish button enabled, but show warning for invalid times)
  bool get isValid => true; // Always enabled for finish button as per requirements
  bool get hasValidTimes => hasValidTimeOrder; // For UI validation display

  // Update start time
  void updateStartTime(TimeOfDay newStartTime) {
    _availability.value = _availability.value.copyWith(startTime: newStartTime);
  }

  // Update end time
  void updateEndTime(TimeOfDay newEndTime) {
    _availability.value = _availability.value.copyWith(endTime: newEndTime);
  }

  // Toggle 24/7 availability
  void toggle247Availability(bool value) {
    _is247Available.value = value;
  }

  // Get current availability for saving
  ListingAvailability get currentAvailability => _availability.value.copyWith(
    is247Available: _is247Available.value,
  );

  // Validate time relationship (start time should be before end time)
  bool get hasValidTimeOrder => _availability.value.isValid;
  String? get timeValidationError => _availability.value.validationMessage;
}
