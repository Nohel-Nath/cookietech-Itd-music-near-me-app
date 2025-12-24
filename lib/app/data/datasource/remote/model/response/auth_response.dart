import 'package:music_near_me/app/data/datasource/remote/model/response/profile_response.dart';


class AuthResponse {
  final String accessToken;
  final String? refreshToken;
  final String? expireAt;
  final String tokenType;
  final ProfileResponse? user;

  AuthResponse({
    required this.accessToken,
    required this.refreshToken,
    required this.expireAt,
    required this.tokenType,
    this.user,
  });

  factory AuthResponse.fromJson(dynamic json) {
    return AuthResponse(
      accessToken: json['access_token'] as String,
      refreshToken: json['refresh_token'] as String?,
      expireAt: json['expire_at'] as String?,
      tokenType: json['token_type'] as String,
      user: json['user'] != null
          ? ProfileResponse.fromJson(json['user'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'access_token': accessToken,
      'refresh_token': refreshToken,
      'expire_at': expireAt,
      'token_type': tokenType,
      'user': user?.toJson(),
    };
  }

  // Helper method to get the formatted bearer token
  String get bearerToken => 'Bearer $accessToken';

  // Helper method to check if the token is expired
  bool isExpired() {
    if (expireAt == null || expireAt!.isEmpty) {
      return false; // If no expiry date is provided, consider it expired
    }
    final expiryDate = DateTime.parse(expireAt!);
    return DateTime.now().isAfter(expiryDate);
  }
}

