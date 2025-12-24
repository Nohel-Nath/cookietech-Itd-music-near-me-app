import 'package:music_near_me/app/data/datasource/local/storage/storage_key.dart';
import 'package:music_near_me/app/data/datasource/local/storage/storage_service.dart';
import '../../../di/service_locator.dart';
import '../../session_service/auth_credential.dart';

/// Contract for reading and persisting AuthCredentials locally.
abstract class AuthLocalDataSource {
  /// Reads the stored credentials, or null if none.
  Future<AuthCredentials?> getAuthCredentials();

  /// Saves or updates the stored credentials.
  Future<void> updateAndSave(AuthCredentials credentials);

  /// Clears the stored credentials.
  Future<void> clear();
}

/// A [AuthLocalDataSource] backed by [StorageService], without in-memory caching.
class SharedPrefAuthLocalDataSource implements AuthLocalDataSource {
  late final StorageService _storage = inject<StorageService>();

  SharedPrefAuthLocalDataSource();

  @override
  Future<AuthCredentials?> getAuthCredentials() {
    return _storage.read<AuthCredentials>(
      StorageKey.authCredentials,
          (json) => AuthCredentials.fromJson(json),
    );
  }

  @override
  Future<void> updateAndSave(AuthCredentials credentials) {
    return _storage.save(
      StorageKey.authCredentials,
      credentials,
    );
  }

  @override
  Future<void> clear() {
    return _storage.clear(StorageKey.authCredentials);
  }
}
