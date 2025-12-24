import 'package:music_near_me/app/data/datasource/remote/model/response/profile_response.dart';


class CompleteProfileResponse {
  final bool? success;
  final String? message;
  final ProfileResponse? user;

  CompleteProfileResponse({
    this.success,
    this.message,
    this.user,
  });

  factory CompleteProfileResponse.fromJson(dynamic json) {
    return CompleteProfileResponse(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      user: json['user'] == null
          ? null
          : ProfileResponse.fromJson(json['user'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'user': user?.toJson(),
    };
  }
}
