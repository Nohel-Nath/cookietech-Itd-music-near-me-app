import '../storage/storable.dart';




class UserConfigResponse implements Storable {
  final bool onboardingCompleted;

  UserConfigResponse({required this.onboardingCompleted});

  @override
  Map<String, dynamic> toJson() {
    return {'onboardingCompleted': onboardingCompleted};
  }

  //from json
  factory UserConfigResponse.fromJson(Map<String, dynamic> json) {
    return UserConfigResponse(
      onboardingCompleted: json['onboardingCompleted'] as bool,
    );
  }
}
