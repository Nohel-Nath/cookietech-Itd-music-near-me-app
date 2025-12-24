
import 'package:music_near_me/app/data/datasource/local/model/user_config_response.dart';
import 'package:music_near_me/app/domain/model/user_config.dart';





extension UserConfigMapper on UserConfig {
  UserConfigResponse toResponse() {
    return UserConfigResponse(onboardingCompleted: onboardingCompleted);
  }
}

extension UserConfigResponseMapper on UserConfigResponse {
  UserConfig toDomain() {
    return UserConfig(onboardingCompleted: onboardingCompleted);
  }
}
