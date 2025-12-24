import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/domain/use_case/register_use_case.dart';
import 'package:music_near_me/app/utlis/log.dart';

class RegistrationViewModel extends ViewModel {
  late final RegisterUseCase _registerUseCase = inject<RegisterUseCase>();

  String _email = '';

  String get email => _email;

  String _name = '';

  String get name => _name;

  String _password = '';

  String get password => _password;

  String _confirmPassword = '';

  String get confirmPassword => _confirmPassword;

  late final MutableState<bool> _isFormValidated = createMutableState<bool>(
    initialValue: false,
  );

  DataState<bool> get isFormValidated => _isFormValidated;

  late final MutableState<bool> _areTermsAccepted = createMutableState<bool>(
    initialValue: false,
  );

  DataState<bool> get areTermsAccepted => _areTermsAccepted;

  late final CommandState<void> registerCommand = createCommandState<Profile>(
    action: _register,
  );

  void onEmailChange(String? email) {
    _email = email ?? '';
  }

  void onNameChange(String? name) {
    _name = name ?? '';
  }

  void onPasswordChange(String? pass) {
    _password = pass?.trim() ?? '';
  }

  void onConfirmPasswordChange(String? pass) {
    _confirmPassword = pass?.trim() ?? '';
  }

  void setIsFormValidated(bool isValid) {
    _isFormValidated.value = isValid;
  }

  Future<Profile> _register() async {
    final params = RegisterParams(name: name, email: email, password: password);
    return await _registerUseCase.execute(params);
  }

  void setAreTermsAccepted(bool? value) {
    if (value == null) {
      Log.debug('Terms acceptance value is null, not changing state');
      return;
    }
    Log.debug('Setting terms accepted state: $value');
    _areTermsAccepted.value = value;
  }
}
