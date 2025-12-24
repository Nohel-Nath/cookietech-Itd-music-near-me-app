import 'dart:io';

import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/gender.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/domain/use_case/get_profile_use_case.dart';
import 'package:music_near_me/app/domain/use_case/update_profile_use_case.dart';

import 'package:music_near_me/app/core/state_management/ViewModel.dart';

class EditProfileViewModel extends ViewModel {
  late final _profileState = createMutableState<Profile?>(
    initialValue: null,
  );

  DataState<Profile?> get profileState => _profileState;

  late final _getProfileUseCase = inject<GetProfileUseCase>();
  late final _updateProfileUseCase = inject<UpdateProfileUseCase>();

  late final initializeCommand = createCommandState<void>(action: _initialize);

  late final updateProfileCommand = createCommandState<Profile>(
    action: _updateProfile,
  );

  // Form fields
  String _name = '';
  String get name => _name;

  String _email = '';
  String get email => _email;

  String _phoneNumber = '';
  String get phoneNumber => _phoneNumber;

  Gender? _gender;
  Gender? get gender => _gender;

  File? _profileImage;
  File? get profileImage => _profileImage;

  String? _cachedImageUrl; // Cache uploaded image URL for retry

  Future<void> _initialize() async {
    final profile = await _getProfileUseCase.execute();
    _profileState.value = profile;
    _name = profile.name;
    _email = profile.email;
    _phoneNumber = profile.phoneNumber ?? '';
    _gender = profile.gender;
  }

  void onNameChange(String? value) {
    _name = value ?? '';
  }

  void onPhoneNumberChange(String? value) {
    _phoneNumber = value ?? '';
  }

  void onGenderChange(Gender? value) {
    _gender = value;
  }

  void onProfileImageChange(File? value) {
    _profileImage = value;
  }

  Future<Profile> _updateProfile() async {
    try {
      final result = await _updateProfileUseCase.execute(
        UpdateProfileParams(
          name: name.isNotEmpty ? name : null,
          profileImage: _cachedImageUrl == null ? profileImage : null, // Only upload if not cached
          cachedImageUrl: _cachedImageUrl, // Use cached URL
          phoneNumber: _phoneNumber,
          gender: _gender,
        ),
      );
      
      // Success - clear cache and return profile
      _cachedImageUrl = null;
      _profileState.value = result.profile;
      return result.profile;
      
    } on ProfileUpdateException catch (e) {
      // Cache the uploaded URL for retry
      _cachedImageUrl = e.uploadedImageUrl;
      rethrow; // Re-throw to let the command handle the error
      
    } on ProfileImageUploadException {
      // Image upload failed, clear cache and let user retry from beginning
      _cachedImageUrl = null;
      rethrow; // Re-throw to let the command handle the error
    }
  }
}