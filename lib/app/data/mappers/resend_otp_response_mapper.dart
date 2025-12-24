// data/mappers/email_verification_mapper.dart


import 'package:music_near_me/app/data/datasource/remote/model/response/resend_otp_response.dart';
import 'package:music_near_me/app/domain/model/otp_sent.dart';




extension ResendOtpResponseMapper on ResendOtpResponse {
  /// Maps an [EmailVerificationResponse] (DTO) to the Domain [OtpSent] entity.
  OtpSent toEmailVerification() {
    return OtpSent(message: message, expiresInMinutes: expiresInMinutes);
  }
}
