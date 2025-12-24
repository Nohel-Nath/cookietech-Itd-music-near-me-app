class RefreshResponse {
  final String accessToken;
  final String tokenType;

  RefreshResponse({
    required this.accessToken,
    required this.tokenType,
  });

  factory RefreshResponse.fromJson(dynamic json) {
    return RefreshResponse(
      accessToken: json['access_token'] as String,
      tokenType: json['token_type'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'access_token': accessToken,
      'token_type': tokenType,
    };
  }

  // Helper method to get the formatted bearer token
  String get bearerToken => 'Bearer $accessToken';

}

