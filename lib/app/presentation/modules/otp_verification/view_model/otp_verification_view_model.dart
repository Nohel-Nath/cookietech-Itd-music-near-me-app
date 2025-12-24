import 'dart:async';


import 'package:music_near_me/app/core/state_management/result/result.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/otp.dart';
import 'package:music_near_me/app/domain/model/otp_sent.dart'
    show OtpSent;
import 'package:music_near_me/app/domain/repository/auth_repository.dart';
import 'package:music_near_me/app/utlis/screen_utils.dart';
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:flutter/cupertino.dart';

enum OtpStatus { initial, inComplete, complete, loading, success, error }

class OtpVerificationViewModel extends ViewModel {
  late final AuthRepository _authRepository = inject<AuthRepository>();

  late CommandState<void> submitOtpCommand = createCommandState();

  late final MutableState<String?> _timerText = createMutableState<String?>(
    initialValue: null,
  );

  DataState<String?> get timerText => _timerText;

  String? _otp;

  String? get otp => _otp;

  late final MutableState<bool> _isOtpComplete = createMutableState<bool>(
    initialValue: false,
  );

  DataState<bool> get isOtpComplete => _isOtpComplete;

  // OTP Widget State Management
  late final MutableState<OtpStatus> _otpStatus = createMutableState<OtpStatus>(
    initialValue: OtpStatus.initial,
  );

  DataState<OtpStatus> get otpStatus => _otpStatus;

  List<String> _otpValues = []; // Initialize as empty growable list
  List<String> get otpValues => _otpValues;

  void initializeOtp(int otpLength) {
    _otpValues = List.filled(otpLength, ''); // Create new list instead of clearing
  }

  void updateOtpValue(int index, String value) {
    if (index >= 0 && index < _otpValues.length) {
      _otpValues[index] = value;
      _updateOtpStatus();
      
      final otpValue = _otpValues.join();
      final isComplete = _otpValues.every((v) => v.isNotEmpty);
      
      onOtpChange(otpValue, isComplete);
    }
  }

  void _updateOtpStatus() {
    final filled = _otpValues.where((v) => v.isNotEmpty).length;
    if (filled == 0) {
      _otpStatus.forceUpdate(OtpStatus.initial);
    } else if (filled < _otpValues.length) {
      _otpStatus.forceUpdate(OtpStatus.inComplete);
    } else if (filled == _otpValues.length) {
      _otpStatus.forceUpdate(OtpStatus.complete);
    }
  }

  void setOtpError() {
    _otpStatus.forceUpdate(OtpStatus.error);
  }

  void clearOtpError() {
    _updateOtpStatus();
  }

  // late final AuthRepository _authRepository = inject<AuthRepository>();

  late final CommandState<OtpSent> resendOtpCommand =
      createCommandState<OtpSent>();

  Future<Result<OtpSent>?> resendOTP({required String email, required OtpType otpType}) async {
    return await resendOtpCommand.executeExact(
      action: () async {
        _timerText.value = '00:00';
        return await _authRepository.resendOtp(
          email: email,
          otpType: otpType,
        );
      },
      onSuccess: (OtpSent otpSent) {
        startTimer(timeInSec: (otpSent.expiresInMinutes ?? 1) * 60);
      },
    );
  }

  Timer? _timer;
  int _start = 0;

  int get start => _start;

  void onOtpChange(String? otp, bool isComplete) {
    debugPrint('otp ----> $otp, isComplete ----> $isComplete');
    _otp = otp;
    _isOtpComplete.value = isComplete;
  }

  void startTimer({int timeInSec = 60}) async {
    _start = timeInSec;
    _timerText.value = formatSeconds(_start);

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_start == 0) {
        timer.cancel();
        _timerText.value = null;
      } else {
        _start--;
        _timerText.value = formatSeconds(_start);
      }
    });
  }

  Future<Result<void>?> submitOtp(
    String email,
    OtpType otpType,
    String otpCode,
  ) async {
    return await submitOtpCommand.executeExact(
      action: () async {
        return await _authRepository.submitOtp(
          SubmitOtp(email: email, otpCode: otpCode, otpType: otpType),
        );
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
