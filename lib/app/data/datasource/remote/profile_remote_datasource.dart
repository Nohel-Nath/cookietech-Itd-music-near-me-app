import 'package:music_near_me/app/data/datasource/remote/base_datasource_impl.dart';
import 'package:music_near_me/app/data/datasource/remote/end_points.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/profile_complete_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/switch_role_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/update_profile_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/complete_profile_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/delete_account_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/profile_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/switch_role_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/update_profile_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/user_details_api_response.dart';




abstract class ProfileRemoteDatasource {
  /// Login with email and password
  ///
  /// Returns [AuthResponse] containing tokens and user info
  /// Throws [NetworkException] if request fails
  Future<ProfileResponse> fetchProfile();

  Future<CompleteProfileResponse> completeProfile(
    ProfileCompleteRequest request,
  );

  Future<SwitchRoleResponse> switchRole(SwitchRoleRequest request);

  /// Get user details by user ID
  ///
  /// Returns [UserDetailsApiResponse] containing user details
  /// Throws [NetworkException] if request fails
  Future<UserDetailsApiResponse> getUserDetails(String userId);

  Future<UpdateProfileResponse> updateProfile(UpdateProfileRequest request);

  /// Delete user account
  ///
  /// Returns [DeleteAccountResponse] containing success message
  /// Throws [NetworkException] if request fails
  Future<DeleteAccountResponse> deleteAccount();
}


class ProfileRemoteDatasourceImpl extends BaseDatasourceImpl
    implements ProfileRemoteDatasource {
  @override
  Future<ProfileResponse> fetchProfile() async {
    return await client.get<ProfileResponse>(
      ApiRoutes.profile.me,
      parser: (data) => ProfileResponse.fromJson(data),
    );
  }

  @override
  Future<CompleteProfileResponse> completeProfile(
    ProfileCompleteRequest request,
  ) async {
    return await client.post<CompleteProfileResponse>(
      ApiRoutes.auth.completeProfile,
      data: request.toJson(),
      parser: (data) {
        return CompleteProfileResponse.fromJson(data);
      },
    );
  }

  @override
  Future<SwitchRoleResponse> switchRole(SwitchRoleRequest request) async {
    return await client.post<SwitchRoleResponse>(
      ApiRoutes.auth.switchRole,
      data: request.toJson(),
      parser: (data) {
        return SwitchRoleResponse.fromJson(data);
      },
    );
  }

  @override
  Future<UpdateProfileResponse> updateProfile(
    UpdateProfileRequest request,
  ) async {
    return await client.put<UpdateProfileResponse>(
      ApiRoutes.profile.updateProfile,
      data: request.toJson(),
      parser: (data) {
        return UpdateProfileResponse.fromJson(data);
      },
    );
  }

  @override
  Future<UserDetailsApiResponse> getUserDetails(String userId) async {
    return await client.get<UserDetailsApiResponse>(
      ApiRoutes.users.getUserDetails(userId),
      parser: (data) => UserDetailsApiResponse.fromJson(data as Map<String, dynamic>),
    );
  }

  @override
  Future<DeleteAccountResponse> deleteAccount() async {
    return await client.delete<DeleteAccountResponse>(
      ApiRoutes.profile.me,
      parser: (data) => DeleteAccountResponse.fromJson(data),
    );
  }
}