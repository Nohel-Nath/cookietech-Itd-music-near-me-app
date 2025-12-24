
import 'package:music_near_me/app/data/datasource/remote/model/response/forgot_password_response.dart';
import 'package:music_near_me/app/domain/model/otp_sent.dart';



extension ForgotPasswordResponseMapper on ForgotPasswordResponse {
  OtpSent toForgotPassword() {
    return OtpSent(message: message, expiresInMinutes: expiresInMinutes);
  }
}
