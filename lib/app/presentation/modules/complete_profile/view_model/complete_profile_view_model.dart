import 'dart:io';

import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/auth_state.dart';
import 'package:music_near_me/app/domain/model/gender.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/domain/model/profile_complete.dart';
import 'package:music_near_me/app/domain/use_case/check_auth_status_use_case.dart' show CheckAuthStatusUseCase;
import 'package:music_near_me/app/domain/use_case/complete_profile_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_profile_use_case.dart';
import 'package:music_near_me/app/domain/use_case/logout_use_case.dart';

import 'package:music_near_me/app/core/state_management/ViewModel.dart';


class CompleteProfileViewModel extends ViewModel {
  late final _profileCompleteState = createMutableState(
    initialValue: const ProfileComplete(),
  );

  DataState<ProfileComplete> get profileCompleteState => _profileCompleteState;

  late final logoutCommand = createCommandState<void>(action: _logout);

  late final _logoutUseCase = inject<LogoutUseCase>();

  late final _completeProfileUseCase = inject<CompleteProfileUseCase>();
  late final _getProfileUseCase = inject<GetProfileUseCase>();

  late final initializeCommand = createCommandState<void>(action: _initialize);

  late final profileCompleteCommand = createCommandState<Profile>(
    action: _completeProfile,
  );

  // Getters for form fields
  String _name = '';

  String get name => _name;

  String _phone = '';

  String get phone => _phone;

  String _countryCode = '+1';

  String get countryCode => _countryCode;

  String _phoneNumber = '';

  String get phoneNumber => _phoneNumber;

  Gender? _gender;

  Gender? get gender => _gender;

  File? _profileImage;

  File? get profileImage => _profileImage;

  String? _cachedImageUrl; // Cache uploaded image URL for retry

  Future<void> _initialize() async {
    final profile = await _getProfileUseCase.execute();
    _name = profile.name;
    
    // Parse phone number to extract country code and number
    if (profile.phoneNumber != null && profile.phoneNumber!.isNotEmpty) {
      _parsePhoneNumber(profile.phoneNumber!);
    }
    
    _profileCompleteState.value = _mapCompleteProfile(profile);
  }

  void _parsePhoneNumber(String fullPhoneNumber) {
    if (fullPhoneNumber.startsWith('+')) {
      // Find the first non-digit after the country code
      int i = 1;
      while (i < fullPhoneNumber.length && fullPhoneNumber[i].contains(RegExp(r'[0-9]'))) {
        i++;
      }
      _countryCode = fullPhoneNumber.substring(0, i);
      _phoneNumber = fullPhoneNumber.substring(i);
    } else {
      _countryCode = '+1';
      _phoneNumber = fullPhoneNumber;
    }
    _phone = fullPhoneNumber;
  }

  ProfileComplete _mapCompleteProfile(Profile profile) {
    return ProfileComplete(
      name: profile.name,
      phone: profile.phoneNumber ?? '',
      gender: profile.gender,
    );
  }

  void onNameChange(String? value) {
    _name = value ?? '';
  }

  void onPhoneChange(String? value) {
    _phone = value ?? '';
  }

  void onCountryCodeChange(String? value) {
    _countryCode = value ?? '+1';
  }

  void onPhoneNumberChange(String? value) {
    _phoneNumber = value ?? '';
    // Update the full phone number
    _phone = '$_countryCode$_phoneNumber';
  }

  void onGenderChange(Gender? value) {
    _gender = value ?? Gender.other;
  }

  void onProfileImageChange(File? value) {
    _profileImage = value;
  }

  Future<void> _logout() async {
    _logoutUseCase.execute();
  }

  Future<Profile> _completeProfile() async {
    try {
      final result = await _completeProfileUseCase.execute(
        ProfileCompleteParams(
          name: name,
          phone: phone,
          gender: gender ?? Gender.other,
          profileImage: _cachedImageUrl == null ? profileImage : null, // Only upload if not cached
          cachedImageUrl: _cachedImageUrl, // Use cached URL
        ),
      );
      
      // Success - clear cache and return profile
      _cachedImageUrl = null;
      return result.profile;
      
    } on ProfileCompletionException catch (e) {
      // Cache the uploaded URL for retry
      _cachedImageUrl = e.uploadedImageUrl;
      rethrow; // Re-throw to let the command handle the error
      
    } on ProfileImageUploadException {
      // Image upload failed, clear cache and let user retry from beginning
      _cachedImageUrl = null;
      rethrow; // Re-throw to let the command handle the error
    }
  }

  late final CheckAuthStatusUseCase _checkAuthStatusUseCase =
  inject<CheckAuthStatusUseCase>();

  late final CommandState<AuthState> authState = createCommandState(
    action: _checkAuthStatus,
  );

  Future<AuthState> _checkAuthStatus() async {
    return await _checkAuthStatusUseCase.execute();
  }
}
