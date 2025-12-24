import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/result/result.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/use_case/reset_password_use_case.dart';
import 'package:music_near_me/app/utlis/log.dart';

class ResetPasswordViewModel extends ViewModel {
  late final ResetPasswordUseCase _resetPasswordUseCase =
      inject<ResetPasswordUseCase>();
  String _newPassword = '';

  String get newPassword => _newPassword;

  String _confirmPassword = '';

  String get confirmPassword => _confirmPassword;

  late final MutableState<bool> _isFormValidated = createMutableState<bool>(
    initialValue: false,
  );

  DataState<bool> get isFormValidated => _isFormValidated;

  late final CommandState<void> resetPasswordCommand =
      createCommandState<void>();

  void onNewPasswordChange(String? password) {
    _newPassword = password?.trim() ?? '';
    Log.debug('New password changed: $_newPassword');
  }

  void onConfirmPasswordChange(String? password) {
    _confirmPassword = password?.trim() ?? '';
    Log.debug('Confirm password changed: $_confirmPassword');
  }

  void setIsFormValidated(bool isValid) {
    Log.debug('Setting form validation state: $isValid');
    _isFormValidated.value = isValid;
  }

  Future<Result<void>?> resetPassword({required String email, required String otpCode}) async {
    return await resetPasswordCommand.executeExact(
      action: () async {
        return await _resetPasswordUseCase.execute(
          ResetPasswordParams(
            email: email,
            newPassword: _confirmPassword,
            otpCode: otpCode,
          ),
        );
      },
    ); // Simulate API call
  }
}
