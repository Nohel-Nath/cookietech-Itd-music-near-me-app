import 'package:music_near_me/app/data/datasource/remote/model/request/submit_otp_request.dart';

import 'package:music_near_me/app/domain/model/otp.dart';

extension SubmitOtpMapper on SubmitOtp {
  /// Maps an [OtpPayload] (DTO) to the domain [SubmitOtp] entity.
  SubmitOtpRequest toSubmitOtpRequest() {
    return SubmitOtpRequest(
      email: email,
      otpCode: otpCode,
      otpType: otpType.value,
    );
  }
}
