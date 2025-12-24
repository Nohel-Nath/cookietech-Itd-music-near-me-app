enum SocialProvider { google, apple }

class GoogleLoginRequest {
  final String idToken;

  GoogleLoginRequest({required this.idToken}); // Always set to 'patient';

  Map<String, dynamic> toJson() {
    return {'id_token': idToken};
  }
}
