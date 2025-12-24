import 'package:music_near_me/app/data/mappers/user_config_mapper.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import '../../../domain/model/user_config.dart';
import '../remote/model/response/profile_response.dart';
import 'model/user_config_response.dart';
import 'storage/storage_key.dart';
import 'storage/storage_service.dart';

/// Contract for reading and persisting a Profile locally.
abstract class ProfileLocalDataSource {
  /// Reads the stored profile, or null if none.
  Future<ProfileResponse?> getProfile();

  /// Saves or updates the stored profile.
  Future<void> updateAndSave(ProfileResponse profile);

  Future<UserConfigResponse?> getUserConfig();

  Future<void> updateUserConfig({required UserConfig config});

  /// Clears the stored profile.
  Future<void> clear();
}

/// A [ProfileLocalDataSource] backed by [StorageService], without in-memory caching.
class SharedPrefProfileLocalDataSource implements ProfileLocalDataSource {
  late final StorageService _storage = inject<StorageService>();

  SharedPrefProfileLocalDataSource();

  @override
  Future<ProfileResponse?> getProfile() {
    return _storage.read<ProfileResponse>(
      StorageKey.userProfile,
      (json) => ProfileResponse.fromJson(json),
    );
  }

  @override
  Future<void> updateAndSave(ProfileResponse profile) {
    return _storage.save(StorageKey.userProfile, profile);
  }

  @override
  Future<void> clear() {
    return _storage.clear(StorageKey.userProfile);
  }

  @override
  Future<UserConfigResponse?> getUserConfig() {
    return _storage.read<UserConfigResponse>(
      StorageKey.onboardingStatus,
      (json) => UserConfigResponse.fromJson(json),
    );
  }

  @override
  Future<void> updateUserConfig({required UserConfig config}) {
    return _storage.save(StorageKey.onboardingStatus, config.toResponse());
  }
}
