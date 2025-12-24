import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/domain/model/otp.dart';
import 'package:music_near_me/app/domain/model/otp_sent.dart';
import 'package:music_near_me/app/presentation/modules/forgot_password/view_model/forgot_password_view_model.dart';
import 'package:music_near_me/app/presentation/modules/otp_verification/otp_verification_screen.dart';
import 'package:music_near_me/app/presentation/shared/models/reset_password_extra.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_app_bar.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_text_field.dart';
import 'package:music_near_me/app/presentation/shared/widget/primary_button.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/routes/app_routes.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/utlis/route_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/utlis/field_validators.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ScreenState<ForgotPasswordScreen> {
  late final viewModel = factoryViewModel(() => ForgotPasswordViewModel());
  final _emailKey = GlobalKey<FormFieldState<String>>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.surface,
      resizeToAvoidBottomInset: true,
      appBar: CustomAppBar(backgroundColor: context.color.surface),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: dimen_24.w,
              vertical: dimen_40.h,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      context.localized.forgotPasswordTitle,
                      style: context.textTheme.headlineLarge,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: dimen_16.h),
                    Text(
                      context.localized.forgotPasswordDesc,
                      style: context.textTheme.bodyLarge?.copyWith(
                        color: context.color.tertiary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: dimen_40.h),
                    CustomFormField(
                      // initialValue: loginViewModel.email,
                      formFieldKey: _emailKey,
                      prefixIcon: Icon(
                        Icons.email_outlined,
                        color: context.color.primary,
                      ),
                      keyboardType: TextInputType.emailAddress,
                      hintText: context.localized.email,
                      borderColor: context.color.primary,
                      onChanged: (value) {
                        viewModel.onEmailChange(value);
                        viewModel.setIsFormValidated(
                          _emailKey.currentState?.validate() ?? false,
                        );
                      },
                      validator: FieldValidators.compose([
                        FieldValidators.required(),
                        FieldValidators.email(),
                      ]),
                    ),
                    SizedBox(height: dimen_32.h),

                    MultiStateBuilder(
                      states: [
                        viewModel.isValidEmail,
                        viewModel.forgotPasswordCommand,
                      ],
                      builder: (context, state, child) => PrimaryLoadingButton(
                        isLoading: viewModel.forgotPasswordCommand.isLoading,
                        enabled: viewModel.isValidEmail.value,
                        onPressed: () async {
                          await _forgotPassword();
                        },
                        child: Text(
                          context.localized.confirm,
                          style: context.textTheme.labelLarge?.copyWith(
                            color: Colors.white,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const Spacer(),
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: context.textTheme.bodyLarge?.copyWith(
                          fontSize: dimen_16.sp,
                        ),
                        children: [
                          TextSpan(text: context.localized.rememberPassword),
                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: GestureDetector(
                              onTap: () {
                                context.pop();
                              },
                              child: Text(
                                context.localized.login,
                                style: context.textTheme.bodyLarge?.copyWith(
                                  fontSize: dimen_16.sp,
                                  color: context.color.primary,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _forgotPassword() async {
    final response = await viewModel.forgotPasswordCommand.execute(
      onError: onError,
    );
    response?.when(
      onSuccess: (sendOtp) {
        context.pushDialog(
          routeName: AppRoutes.otpVerification.name,
          // useSafeArea: true,
          barrierDismissible: false,
          isFullScreenDialog: true,
          builder: (context) => OtpVerificationScreen(
            email: viewModel.email,
            type: OtpType.passwordReset,
            otpLength: 4,
            otpSentInitial: OtpSent(expiresInMinutes: 1),
            onVerified: (otp) {
              context.pop();
              context.pushNamed(
                AppRoutes.resetPassword.name,
                extra: ResetPasswordExtra(email: viewModel.email, otpCode: otp),
              );
            },
            // resend: () async {
            //   return await viewModel.forgotPasswordCommand.execute();
            // },
          ),
        );
      },
    );
  }
}
