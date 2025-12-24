import 'dart:io';


import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/gender.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/domain/repository/file_upload_repository.dart';
import 'package:music_near_me/app/domain/repository/profile_repository.dart';


/// Result of update profile operation
class UpdateProfileResult {
  final Profile profile;
  final String? uploadedImageUrl;

  const UpdateProfileResult({
    required this.profile,
    this.uploadedImageUrl,
  });
}

/// Exception thrown when profile image upload fails
class ProfileImageUploadException implements Exception {
  final String message;
  
  const ProfileImageUploadException(this.message);
  
  @override
  String toString() => 'ProfileImageUploadException: $message';
}

/// Exception thrown when profile update fails
class ProfileUpdateException implements Exception {
  final String message;
  final String? uploadedImageUrl; // Preserve uploaded URL for retry
  
  const ProfileUpdateException(this.message, {this.uploadedImageUrl});
  
  @override
  String toString() => 'ProfileUpdateException: $message';
}

class UpdateProfileParams {
  final String? name;
  final String? phoneNumber;
  final Gender? gender;
  final String? profileImageUrl;
  final File? profileImage;
  final String? cachedImageUrl; // Add cached URL to avoid re-upload

  const UpdateProfileParams({
    this.name,
    this.phoneNumber,
    this.gender,
    this.profileImageUrl,
    this.profileImage,
    this.cachedImageUrl,
  });

  UpdateProfileParams copyWith({
    String? name,
    String? phoneNumber,
    Gender? gender,
    String? profileImageUrl,
    File? profileImage,
    String? cachedImageUrl,
  }) {
    return UpdateProfileParams(
      name: name ?? this.name,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      gender: gender ?? this.gender,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      profileImage: profileImage ?? this.profileImage,
      cachedImageUrl: cachedImageUrl ?? this.cachedImageUrl,
    );
  }
}

/// Use case for handling update profile flow.
class UpdateProfileUseCase {
  late final ProfileRepository _profileRepository = inject<ProfileRepository>();
  late final FileUploadRepository _fileUploadRepository = inject<FileUploadRepository>();

  /// Executes the update profile flow and returns the [Profile] response.
  ///
  /// Throws on failure.
  Future<UpdateProfileResult> execute(UpdateProfileParams params) async {
    String? profileImagePath = params.profileImageUrl;

    // Check if we have a cached image URL first
    if (params.cachedImageUrl != null) {
      // Use cached URL, no need to re-upload
      profileImagePath = params.cachedImageUrl;
    } else if (params.profileImage != null) {
      // Upload profile image if provided and not cached
      try {
        final uploadedUrls = await _fileUploadRepository.uploadImages([params.profileImage!]);
        profileImagePath = uploadedUrls.isNotEmpty ? uploadedUrls.first : null;
      } catch (e) {
        // Re-throw upload error so caller can handle it
        throw ProfileImageUploadException('Failed to upload profile image: $e');
      }
    }

    try {
      final profile = await _profileRepository.updateProfile(
        name: params.name,
        phoneNumber: params.phoneNumber,
        gender: params.gender?.name.toUpperCase(),
        profileImageUrl: profileImagePath,
      );

      return UpdateProfileResult(
        profile: profile,
        uploadedImageUrl: profileImagePath,
      );
    } catch (e) {
      // If profile update fails but image was uploaded, return the uploaded URL
      // so it can be cached for retry
      throw ProfileUpdateException(
        'Failed to update profile: $e',
        uploadedImageUrl: profileImagePath,
      );
    }
  }
}
