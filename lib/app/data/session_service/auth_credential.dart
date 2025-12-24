
import '../datasource/local/storage/storable.dart';




class AuthCredentials implements Storable {
  final String? email;
  final String? accessToken;
  final String? refreshToken;
  final String? provider;

  AuthCredentials({
    this.email,
    this.accessToken,
    this.refreshToken,
    this.provider,
  });

  factory AuthCredentials.fromJson(Map<String, dynamic> json) {
    return AuthCredentials(
      email: json['email'] as String?,
      accessToken: json['accessToken'] as String?,
      refreshToken: json['refreshToken'] as String?,
      provider: json['provider'] as String?,
    );
  }

  // Sentinel for distinguishing "not provided" vs explicit null in copyWith
  static const Object _unset = Object();

  /// Returns a new instance with selectively overridden fields.
  ///
  /// Pass a value to override it; omit to keep the current value; pass `null`
  /// explicitly to clear a field.
  AuthCredentials copyWith({
    Object? email = _unset,
    Object? accessToken = _unset,
    Object? refreshToken = _unset,
    Object? provider = _unset,
  }) {
    return AuthCredentials(
      email: identical(email, _unset) ? this.email : email as String?,
      accessToken: identical(accessToken, _unset) ? this.accessToken : accessToken as String?,
      refreshToken: identical(refreshToken, _unset) ? this.refreshToken : refreshToken as String?,
      provider: identical(provider, _unset) ? this.provider : provider as String?,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'accessToken': accessToken,
      'refreshToken': refreshToken,
      'provider': provider,
    };
  }

  @override
  String toString() {
    return 'AuthCredentials(email: $email, accessToken: ${accessToken != null ? '***' : null}, '
        'refreshToken: ${refreshToken != null ? '***' : null}, provider: $provider)';
  }
}
