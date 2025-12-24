
import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/domain/model/otp.dart';
import 'package:music_near_me/app/domain/model/otp_sent.dart';
import 'package:music_near_me/app/presentation/modules/otp_verification/view_model/otp_verification_view_model.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_app_bar.dart';
import 'package:music_near_me/app/presentation/shared/widget/primary_button.dart';
import 'package:music_near_me/app/presentation/styles/colors.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:music_near_me/app/presentation/shared/widget/otp/otp_widget.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';


class OtpVerificationScreen extends StatefulWidget {
  final int otpLength;
  final String email;
  final OtpType type;
  final OtpSent otpSentInitial;
  final void Function(String otp) onVerified;

  // final Future<Result<OtpSent>?> Function() resend;

  const OtpVerificationScreen({
    super.key,
    required this.otpLength,
    required this.otpSentInitial,
    required this.onVerified,
    // required this.resend,
    required this.email,
    required this.type,
  });

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends ScreenState<OtpVerificationScreen> {
  late OtpVerificationViewModel viewModel = factoryViewModel(
    () => OtpVerificationViewModel(),
  );

  @override
  void initState() {
    viewModel.startTimer(
      timeInSec: (widget.otpSentInitial.expiresInMinutes ?? 1) * 60,
    );
    viewModel.initializeOtp(widget.otpLength);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.surface,
      appBar: const CustomAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: dimen_24.w,
            vertical: dimen_20.h,
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height - 
                        MediaQuery.of(context).padding.top - 
                        MediaQuery.of(context).padding.bottom - 
                        kToolbarHeight - 
                        dimen_40.h, // Account for padding
            ),
            child: IntrinsicHeight(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
            Text(
              context.localized.otpVerificationTitle,
              style: context.textTheme.headlineLarge,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: dimen_20.h),
            Text(
              context.localized.otpVerificationDesc,
              style: context.textTheme.bodyLarge?.copyWith(color: darkGrey),
              textAlign: TextAlign.center,
            ),
            Text(
              widget.email,
              style: context.textTheme.bodyLarge?.copyWith(
                color: context.color.primary,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: dimen_32.h),
            StateBuilder<OtpStatus>(
              state: viewModel.otpStatus,
              builder: (context, status, _) {
                return OtpWidget(
                  otpLength: widget.otpLength,
                  otpValues: viewModel.otpValues,
                  onOtpValueChanged: (index, value) {
                    viewModel.clearOtpError(); // Clear error when user starts typing
                    viewModel.updateOtpValue(index, value);
                  },
                  getBorderColor: (index, isFilled) {
                    if (status == OtpStatus.error) {
                      return context.color.error;
                    } else if (isFilled) {
                      return context.color.primary;
                    } else {
                      return context.color.surfaceDim;
                    }
                  },
                  onChanged: (otp, isComplete) {
                    viewModel.onOtpChange(otp, isComplete);
                  },
                );
              },
            ),
            SizedBox(height: dimen_32.h),
            MultiStateBuilder(
              states: [viewModel.submitOtpCommand, viewModel.isOtpComplete],
              builder: (context, state, widget) {
                return PrimaryLoadingButton(
                  isLoading: viewModel.submitOtpCommand.isLoading,
                  enabled: viewModel.isOtpComplete.value,
                  onPressed: () async {
                    if (viewModel.otp == null) {
                      return;
                    }
                    final response = await viewModel.submitOtp(
                      this.widget.email,
                      this.widget.type,
                      viewModel.otp!,
                    );
                    response?.when(
                      onSuccess: (value) {
                        if (context.mounted) {
                          this.widget.onVerified(viewModel.otp!);
                        }
                      },
                      onError: (error, stackTrace) {
                        if (context.mounted) {
                          viewModel.setOtpError();
                          onError(error);
                        }
                      },
                    );
                  },
                  child: Text(
                    context.localized.verify,
                    style: context.textTheme.labelLarge?.copyWith(
                      color: Colors.white,
                      fontSize: dimen_16.sp,
                    ),
                  ),
                );
              },
            ),
            const Spacer(),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  context.localized.didNotReceiveCode,
                  style: context.textTheme.titleLarge?.copyWith(
                    color: darkGrey,
                  ),
                ),
                MultiStateBuilder(
                  states: [viewModel.timerText, viewModel.resendOtpCommand],
                  builder: (context, _, _) {
                    final showResend =
                        viewModel.timerText.value == null &&
                        !viewModel.resendOtpCommand.isLoading;
                    if (showResend) {
                      // Show active resend
                      return RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          style: context.textTheme.titleLarge?.copyWith(
                            color: context.color.primary,
                          ),
                          children: [
                            WidgetSpan(
                              alignment: PlaceholderAlignment.middle,
                              child: GestureDetector(
                                onTap: () async {
                                  final response = await viewModel.resendOTP(
                                    email: widget.email,
                                    otpType: widget.type,
                                  );
                                  // response?.when(
                                  //   onSuccess: (value) {
                                  //     if (context.mounted) {
                                  //       viewModel.startTimer(
                                  //         timeInSec:
                                  //             (value.expiresInMinutes ?? 0) *
                                  //             60,
                                  //       );
                                  //     }
                                  //   },
                                  // );
                                },
                                child: Text(
                                  ' ${context.localized.resend}',
                                  style: context.textTheme.titleLarge?.copyWith(
                                    color: context.color.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    } else {
                      // Show disabled resend with timer
                      return RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          style: context.textTheme.titleLarge?.copyWith(
                            color: darkGrey,
                          ),
                          children: [
                            WidgetSpan(
                              alignment: PlaceholderAlignment.middle,
                              child: Text(
                                '  ${context.localized.resend_in} ${viewModel.timerText.value}',
                                style: context.textTheme.titleLarge?.copyWith(
                                  color: darkGrey,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }
                  },
                ),
              ],
            ),
            SizedBox(height: dimen_24.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
