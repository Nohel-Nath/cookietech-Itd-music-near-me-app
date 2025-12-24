
import 'package:music_near_me/app/data/datasource/remote/model/response/host_profile_response.dart';
import 'package:music_near_me/app/domain/model/host_profile.dart';
import 'package:music_near_me/app/utlis/date_time_utils.dart';

  

extension HostProfileResponseMapper on HostProfileResponse {
  /// Maps a [HostProfileResponse] (DTO) to the Domain [HostProfile] entity.
  HostProfile toHostProfile() {
    return HostProfile(
      id: id ?? '',
      name: name ?? '',
      phone: phone,
      email: email ?? '',
      profileImageUrl: profileImageUrl,

      joinedDate: DateTimeutlis.utcStringToLocal(joinedDate),
  

  
      isVerified: isVerified ?? false,
      totalListings: totalListings ?? 0,
      completedBookings: completedBookings ?? 0,
      averageRating: averageRating ?? 0,
      totalReviews: totalReviews ?? 0,
    );
  }

}
