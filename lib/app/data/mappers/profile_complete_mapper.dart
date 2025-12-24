import '../../domain/model/profile_complete.dart';
import '../datasource/remote/model/request/profile_complete_request.dart';

extension ProfileCompleteMapper on ProfileComplete {
  /// Converts the domain model into the new structured request DTO.
  ProfileCompleteRequest toDto({String? profileImagePath}) {
    return ProfileCompleteRequest(
      name: name,
      phone: phone,
      gender: gender?.name.toLowerCase() ?? 'male',
      profileImage: profileImagePath ?? '',
    );
  }
}
