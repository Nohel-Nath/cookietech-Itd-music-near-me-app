// auth_token_repository.dart
import 'auth_credential.dart';

/// Reads and writes the current AuthCredentials (e.g. SharedPreferences, secure storage).
abstract class SessionService {
  String? get accessToken;
  String? get refreshToken;
  String? get email;
  String? get provider;
  bool get isLoggedIn;
  Future<void> saveAuthCredentials(AuthCredentials creds);
  Future<void> updateAccessToken(String accessToken);
  Future<void> clear();
}