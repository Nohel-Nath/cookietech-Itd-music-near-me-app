


import 'package:music_near_me/app/data/datasource/remote/model/response/profile_response.dart';



class UpdateProfileResponse {
  final bool success;
  final String message;
  final ProfileResponse user;

  const UpdateProfileResponse({
    required this.success,
    required this.message,
    required this.user,
  });

  factory UpdateProfileResponse.fromJson(dynamic json) {
    return UpdateProfileResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      user: ProfileResponse.fromJson(json['user']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'user': user.toJson(),
    };
  }
}
