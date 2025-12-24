
import '../../utlis/log.dart';
import '../datasource/local/storage/storage_key.dart';
import '../datasource/local/storage/storage_service.dart';



  

import 'auth_credential.dart';
import 'session_service.dart';

/// Caches tokens in RAM and persists them using StorageService.
class SessionManager implements SessionService {
  AuthCredentials? _credentials;

  final StorageService _storage;

  SessionManager._(this._storage, this._credentials);

  /// Reads any saved credentials and returns a ready-to-use provider.
  static Future<SessionManager> create({
    required StorageService storage,
  }) async {
    final creds = await storage.read<AuthCredentials>(
      StorageKey.authCredentials,
      (json) => AuthCredentials.fromJson(json),
    );
    return SessionManager._(storage, creds);
  }

  @override
  String? get accessToken => _credentials?.accessToken;

  @override
  String? get refreshToken {
    return _credentials?.refreshToken;
  }

  @override
  bool get isLoggedIn => _credentials?.accessToken != null;

  @override
  Future<void> saveAuthCredentials(AuthCredentials credentials) async {
    _credentials = credentials;
    Log.info(credentials.toString());
    await _storage.save(StorageKey.authCredentials, credentials);
  }



  @override
  Future<void> clear() async {
    _credentials = null;
    await _storage.clear(StorageKey.authCredentials);
    await _storage.clear(StorageKey.userProfile);
  }

  @override
  String? get email => _credentials?.email;

  @override
  String? get provider => _credentials?.provider;

  @override
  Future<void> updateAccessToken(String accessToken) async{
    await saveAuthCredentials(
      _credentials!.copyWith(
          accessToken: accessToken
      )
    );
  }
}
