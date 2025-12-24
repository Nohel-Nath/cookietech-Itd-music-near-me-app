  
import 'package:music_near_me/app/core/state_management/result/result.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/auth_state.dart';
import 'package:music_near_me/app/domain/use_case/google_login_use_case.dart';
import 'package:music_near_me/app/domain/use_case/apple_login_use_case.dart';
import 'package:flutter/cupertino.dart';

import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/domain/use_case/login_use_case.dart';

class LoginViewModel extends ViewModel {
  late final LoginUseCase _loginUseCase = inject<LoginUseCase>();
  late final GoogleLoginUseCase _googleLoginUseCase =
      inject<GoogleLoginUseCase>();
  late final AppleLoginUseCase _appleLoginUseCase = inject<AppleLoginUseCase>();

  String _email = '';

  String get email => _email;

  String _password = '';

  String get password => _password;

  late final MutableState<bool> _isFormValidated = createMutableState<bool>(
    initialValue: false,
  );

  DataState<bool> get isFormValidated => _isFormValidated;

  late final CommandState<AuthState> loginCommand =
      createCommandState<AuthState>(action: _login);

  late final CommandState<AuthState> googleLoginCommand =
      createCommandState<AuthState>();

  late final CommandState<AuthState> appleLoginCommand =
      createCommandState<AuthState>();

  void onEmailChange(String? email) {
    debugPrint('email ----> $email');
    _email = email ?? '';
  }

  void onPasswordChange(String? pass) {
    debugPrint('pass ----> $pass');
    _password = pass ?? '';
  }

  void setIsFormValidated(bool isValid) {
    _isFormValidated.value = isValid;
  }

  Future<AuthState> _login() async {
    final params = LoginParams(username: email, password: password);
    return _loginUseCase.execute(params);
  }

  Future<Result<AuthState>?> loginWithGoogle({
    required String email,
    required String idToken,
  }) async {
    return await googleLoginCommand.executeExact(
      action: () async {
        final params = GoggleLoginParams(email: email, idToken: idToken);
        return await _googleLoginUseCase.execute(params);
      },
    );
  }

  Future<Result<AuthState>?> loginWithApple({
    required String email,
    required String idToken,
    required String givenName,
    required String familyName,
  }) async {
    return await appleLoginCommand.executeExact(
      action: () async {
        final params = AppleLoginParams(
          email: email,
          idToken: idToken,
          givenName: givenName,
          familyName: familyName,
        );
        return await _appleLoginUseCase.execute(params);
      },
    );
  }
}
