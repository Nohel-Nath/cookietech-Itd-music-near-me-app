import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/result/result.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/otp.dart';
import 'package:music_near_me/app/domain/model/otp_sent.dart';

import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/domain/repository/auth_repository.dart';
import 'package:music_near_me/app/domain/use_case/logout_use_case.dart';

class EmailVerificationViewModel extends ViewModel {
  late final AuthRepository _authRepository = inject<AuthRepository>();
  late final LogoutUseCase _logoutUseCase = inject<LogoutUseCase>();

  late final CommandState<OtpSent> sendOtpCommand =
      createCommandState<OtpSent>();

  Future<Result<OtpSent>?> sendOtp({required String email}) async {
    return await sendOtpCommand.executeExact(
      action: () async {
        return await _authRepository.resendOtp(
          email: email,
          otpType: OtpType.emailVerification,
        );
      },
    );
  }

  void logout() {
    _logoutUseCase.execute();
  }
}
