
import 'package:music_near_me/app/data/datasource/remote/model/response/complete_profile_response.dart';
import 'package:music_near_me/app/data/mappers/profile_response_mapper.dart';
import 'package:music_near_me/app/domain/model/profile.dart';

extension CompleteProfileResponseMapper on CompleteProfileResponse {
  Profile toProfile() {
    if (user == null) {
      throw Exception('User data is missing in the response');
    }
    return user!.toProfile();
  }
} 