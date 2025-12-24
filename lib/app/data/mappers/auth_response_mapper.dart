import 'package:music_near_me/app/data/datasource/remote/model/response/auth_response.dart';
import 'package:music_near_me/app/data/mappers/profile_response_mapper.dart';
import 'package:music_near_me/app/data/session_service/auth_credential.dart';
import 'package:music_near_me/app/domain/model/profile.dart';



extension AuthResponseToCredentialMapper on AuthResponse {
  AuthCredentials toCredentials({String? email, String? provider}) {
    return AuthCredentials(
      accessToken: accessToken,
      refreshToken: refreshToken,
      email: email,
      provider: provider,
    );
  }

  Profile? toProfile() {
    return user?.toProfile();
  }
} 