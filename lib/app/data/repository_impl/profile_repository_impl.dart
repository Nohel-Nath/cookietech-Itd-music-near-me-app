import 'package:music_near_me/app/data/datasource/local/profile_local_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/profile_complete_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/switch_role_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/update_profile_request.dart';
import 'package:music_near_me/app/data/datasource/remote/profile_remote_datasource.dart';
import 'package:music_near_me/app/data/mappers/complete_profile_response_mapper.dart';
import 'package:music_near_me/app/data/mappers/profile_response_mapper.dart';
import 'package:music_near_me/app/data/mappers/switch_role_response_mapper.dart';
import 'package:music_near_me/app/data/mappers/user_config_mapper.dart';
import 'package:music_near_me/app/data/mappers/user_details_api_response_mapper.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/domain/model/user_config.dart';
import 'package:music_near_me/app/domain/repository/profile_repository.dart';

class ProfileRepositoryImpl extends ProfileRepository {
  late final ProfileRemoteDatasource _remoteDataSource =
      inject<ProfileRemoteDatasource>();
  late final ProfileLocalDataSource _localDataSource =
      inject<ProfileLocalDataSource>();

  Profile? _profile;

  @override
  Profile? get profile => _profile;

  @override
  Future<Profile> getProfile({bool forceRefresh = false}) async {
    if (forceRefresh) {
      _profile = await _fetchProfileFromNetworkAndStoreLocally();
    }
    _profile ??=
        (await _getFromLocal()) ??
        (await _fetchProfileFromNetworkAndStoreLocally());

    return _profile!;
  }

  Future<Profile> _fetchProfileFromNetworkAndStoreLocally() async {
    final response = await _remoteDataSource.fetchProfile();
    _localDataSource.updateAndSave(response);
    return response.toProfile();
  }

  Future<Profile?> _getFromLocal() async {
    final localProfileResponse = await _localDataSource.getProfile();
    return localProfileResponse?.toProfile();
  }

  @override
  Future<Profile> completeProfile({
    required String name,
    required String phone,
    required String gender,
    required String? profileImagePath,
  }) async {
    final response = await _remoteDataSource.completeProfile(
      ProfileCompleteRequest(
        name: name,
        phone: phone,
        gender: gender,
        profileImage: profileImagePath,
      ),
    );

    _localDataSource.updateAndSave(response.user!);

    return response.toProfile();
  }

  @override
  Future<UserConfig?> getUserConfig() async {
    final response = await _localDataSource.getUserConfig();
    return response?.toDomain();
  }

  @override
  Future<void> updateOnboardingStatus({required bool isOnboarded}) {
    final config = UserConfig(onboardingCompleted: isOnboarded);
    return _localDataSource.updateUserConfig(config: config);
  }

  @override
  Future<UserRole> switchRole(UserRole toRole) async {
    final response = await _remoteDataSource.switchRole(
      SwitchRoleRequest(role: toRole.name),
    );
    return response.toUserRole();
  }

  @override
  Future<Profile> updateProfile({
    String? name,
    String? phoneNumber,
    String? gender,
    String? profileImageUrl,
  }) async {
    final request = UpdateProfileRequest(
      name: name,
      phoneNumber: phoneNumber,
      gender: gender,
      profileImageUrl: profileImageUrl,
    );

    final response = await _remoteDataSource.updateProfile(request);

    // Update local storage with the updated profile
    _localDataSource.updateAndSave(response.user);

    // Update the cached profile
    _profile = response.user.toProfile();

    return _profile!;
  }

  @override
  Future<Profile> getUserDetails(String userId) async {
    final response = await _remoteDataSource.getUserDetails(userId);
    return response.toProfile();
  }

  @override
  Future<void> deleteAccount() async {
    await _remoteDataSource.deleteAccount();
    // Clear local profile data after successful deletion
    _profile = null;
  }

  @override
  Future<void> clearCache() async {
    _profile = null;
  }
}
