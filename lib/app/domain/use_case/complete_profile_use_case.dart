import 'dart:io';


import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/gender.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/domain/repository/file_upload_repository.dart';
import 'package:music_near_me/app/domain/repository/profile_repository.dart';

/// Result of complete profile operation
class CompleteProfileResult {
  final Profile profile;
  final String? uploadedImageUrl;

  const CompleteProfileResult({required this.profile, this.uploadedImageUrl});
}

/// Exception thrown when profile image upload fails
class ProfileImageUploadException implements Exception {
  final String message;

  const ProfileImageUploadException(this.message);

  @override
  String toString() => 'ProfileImageUploadException: $message';
}

/// Exception thrown when profile completion fails
class ProfileCompletionException implements Exception {
  final String message;
  final String? uploadedImageUrl; // Preserve uploaded URL for retry

  const ProfileCompletionException(this.message, {this.uploadedImageUrl});

  @override
  String toString() => 'ProfileCompletionException: $message';
}

class ProfileCompleteParams {
  final String name;
  final String phone;
  final Gender gender;
  final File? profileImage;
  final String? cachedImageUrl; // Add cached URL to avoid re-upload

  const ProfileCompleteParams({
    required this.name,
    required this.phone,
    required this.gender,
    this.profileImage,
    this.cachedImageUrl,
  });

  ProfileCompleteParams copyWith({
    String? name,
    String? phone,
    Gender? gender,
    File? profileImage,
    String? cachedImageUrl,
  }) {
    return ProfileCompleteParams(
      name: name ?? this.name,
      phone: phone ?? this.phone,
      gender: gender ?? this.gender,
      profileImage: profileImage ?? this.profileImage,
      cachedImageUrl: cachedImageUrl ?? this.cachedImageUrl,
    );
  }
}

/// Use case for handling complete profile flow.
class CompleteProfileUseCase {
  late final ProfileRepository _profileRepository = inject<ProfileRepository>();
  late final FileUploadRepository _fileUploadRepository =
      inject<FileUploadRepository>();

  /// Executes the complete profile flow and returns the [Profile] response.
  ///
  /// Throws on failure.
  Future<CompleteProfileResult> execute(ProfileCompleteParams params) async {
    String? profileImagePath;

    // Check if we have a cached image URL first
    if (params.cachedImageUrl != null) {
      // Use cached URL, no need to re-upload
      profileImagePath = params.cachedImageUrl;
    } else if (params.profileImage != null) {
      // Upload profile image if provided and not cached
      try {
        final uploadedUrls = await _fileUploadRepository.uploadImages([
          params.profileImage!,
        ]);
        profileImagePath = uploadedUrls.isNotEmpty ? uploadedUrls.first : null;
      } catch (e) {
        // Re-throw upload error so caller can handle it
        throw ProfileImageUploadException('Failed to upload profile image: $e');
      }
    }

    final profile = await _profileRepository.completeProfile(
      name: params.name,
      phone: params.phone,
      gender: params.gender.name.toUpperCase(),
      profileImagePath: profileImagePath,
    );

    return CompleteProfileResult(
      profile: profile,
      uploadedImageUrl: profileImagePath,
    );
  }
}
