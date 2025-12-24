import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/otp_sent.dart' show OtpSent;
import 'package:music_near_me/app/domain/use_case/forgot_password_use_case.dart';
import 'package:music_near_me/app/utlis/log.dart';
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';

class ForgotPasswordViewModel extends ViewModel {
  late final ForgotPasswordUseCase _forgotPasswordUseCase =
      inject<ForgotPasswordUseCase>();

  String _email = '';

  String get email => _email;

  late final MutableState<bool> _isValidEmail = createMutableState<bool>(
    initialValue: false,
  );

  DataState<bool> get isValidEmail => _isValidEmail;

  late final CommandState<OtpSent> forgotPasswordCommand =
      createCommandState<OtpSent>(action: _forgotPassword);

  void onEmailChange(String? email) {
    _email = email ?? '';
    Log.debug('Email changed: $_email');
  }

  void setIsFormValidated(bool isValid) {
    Log.debug('Setting form validation state: $isValid');
    _isValidEmail.value = isValid;
  }

  Future<OtpSent> _forgotPassword() async {
    final params = ForgotPasswordParams(email: email);
    return _forgotPasswordUseCase.execute(params);
  }
}
