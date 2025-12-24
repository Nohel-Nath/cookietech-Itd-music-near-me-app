import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/domain/model/otp.dart';
import 'package:music_near_me/app/domain/model/otp_sent.dart';
import 'package:music_near_me/app/presentation/modules/otp_verification/otp_verification_screen.dart';
import 'package:music_near_me/app/presentation/modules/registration/view_model/registration_view_model.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_app_bar.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_text_field.dart';
import 'package:music_near_me/app/presentation/shared/widget/password_text_field.dart';
import 'package:music_near_me/app/presentation/shared/widget/primary_button.dart';
import 'package:music_near_me/app/presentation/shared/widget/terms_and_conditions_checkbox.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/routes/app_routes.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/utlis/field_validators.dart';
import 'package:music_near_me/app/utlis/log.dart';
import 'package:music_near_me/app/utlis/route_ext.dart';
import 'package:music_near_me/app/data/datasource/remote/end_points.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends ScreenState<RegistrationScreen> {
  late final viewModel = factoryViewModel(() => RegistrationViewModel());
  final _emailKey = GlobalKey<FormFieldState<String>>();
  final _nameKey = GlobalKey<FormFieldState<String>>();
  final _passwordKey = GlobalKey<FormFieldState<String>>();
  final _confirmPasswordKey = GlobalKey<FormFieldState<String>>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(
          'Create Account',
          style: context.textTheme.headlineLarge?.copyWith(
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            color: context.color.tertiary,
          ),
        ),
        leading: Padding(
          padding: EdgeInsets.only(left: dimen_12.w),
          child: CircleIconButton(
            icon: Icons.arrow_back,
            onPressed: () => Navigator.of(context).maybePop(),
            backgroundColor: Colors.white,
            iconColor: context.color.tertiary,
            borderColor: context.color.tertiary,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: dimen_24.w,
                  vertical: dimen_20.h,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: 400.w, // Limit form width for better centering
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(height: dimen_20.h),
                      CustomFormField(
                        formFieldKey: _nameKey,
                        onChanged: (value) {
                          viewModel.onNameChange(value);
                          _nameKey.currentState?.validate();
                          _validateStepByStep();
                        },
                        initialValue: viewModel.name,
                        prefixIcon: Icon(
                          Icons.account_circle,
                          color: context.color.primary,
                        ),
                        keyboardType: TextInputType.name,
                        hintText: 'Full Name',
                        borderColor: context.color.primary,
                        validator: FieldValidators.compose([
                          FieldValidators.required(),
                        ]),
                      ),
                      SizedBox(height: dimen_20.h),
                      CustomFormField(
                        formFieldKey: _emailKey,
                        onChanged: (value) {
                          viewModel.onEmailChange(value);
                          _emailKey.currentState?.validate();
                          _validateStepByStep();
                        },
                        initialValue: viewModel.email,
                        prefixIcon: Icon(
                          Icons.email_outlined,
                          color: context.color.primary,
                        ),
                        keyboardType: TextInputType.emailAddress,
                        hintText: 'Email',
                        borderColor: context.color.primary,
                        validator: FieldValidators.compose([
                          FieldValidators.required(),
                          FieldValidators.email(),
                        ]),
                      ),
                      SizedBox(height: dimen_20.h),
                      PasswordFormField(
                        formFieldKey: _passwordKey,
                        onChanged: (value) {
                          viewModel.onPasswordChange(value);
                          _passwordKey.currentState?.validate();
                          _validateStepByStep();
                        },
                        initialValue: viewModel.password,
                        hintText: 'Password',
                        borderColor: context.color.primary,
                        iconColor: context.color.primary,
                        validator: FieldValidators.compose([
                          FieldValidators.required(),
                          FieldValidators.minLength(8),
                          FieldValidators.password(),
                        ]),
                      ),
                      SizedBox(height: dimen_20.h),
                      PasswordFormField(
                        formFieldKey: _confirmPasswordKey,
                        onChanged: (value) {
                          viewModel.onConfirmPasswordChange(value);
                          _confirmPasswordKey.currentState?.validate();
                          _validateStepByStep();
                        },
                        initialValue: viewModel.confirmPassword,
                        hintText: 'Confirm Password',
                        borderColor: context.color.primary,
                        iconColor: context.color.primary,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Confirm password is required';
                          }
                          if (viewModel.password.isEmpty) {
                            return 'Please enter password first';
                          }
                          if (value != viewModel.password) {
                            return 'Passwords do not match';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: dimen_16.h),
                      StateBuilder(
                        state: viewModel.areTermsAccepted,
                        builder: (context, areTermsAccepted, _) {
                          return TermsAndConditionsCheckbox(
                            value: areTermsAccepted,
                            onChanged: (value) {
                              viewModel.setAreTermsAccepted(value);
                              _validateStepByStep();
                            },
                            onTermsTapped: () {
                              context.pushNamed(
                                AppRoutes.webView.name,
                                extra: {
                                  'url': ApiRoutes.webview.termsOfService,
                                  'title': 'Terms & Conditions',
                                },
                              );
                            },
                          );
                        },
                      ),
                      SizedBox(height: dimen_24.h),
                    ],
                  ),
                ),
              ),
            ),
          ),
          // Bottom section with Sign Up button and login link
          Container(
            padding: EdgeInsets.all(dimen_24.w),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10.0,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                MultiStateBuilder(
                  states: [
                    viewModel.isFormValidated,
                    viewModel.areTermsAccepted,
                    viewModel.registerCommand,
                  ],
                  builder: (context, state, child) {
                    Log.debug(
                      'Button enabled state: ${viewModel.isFormValidated.value}',
                    );
                    return SizedBox(
                      height: 56.h,
                      width: double.infinity,
                      child: PrimaryLoadingButton(
                        isLoading: viewModel.registerCommand.isLoading,
                        enabled:
                            viewModel.isFormValidated.value &&
                            viewModel.areTermsAccepted.value,
                        onPressed: () async {
                          await _register();
                        },
                        child: Text(
                          'Sign Up',
                          style: context.textTheme.labelLarge?.copyWith(
                            color: Colors.white,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(height: dimen_16.h),
                Center(
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: context.textTheme.bodyLarge?.copyWith(
                        fontSize: 15.sp,
                        color: Colors.grey.shade600,
                      ),
                      children: [
                        const TextSpan(text: 'Already have an account? '),
                        WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: GestureDetector(
                            onTap: () {
                              context.pop();
                            },
                            child: Text(
                              'Sign In',
                              style: context.textTheme.bodyLarge?.copyWith(
                                color: context.color.primary,
                                fontWeight: FontWeight.w500,
                                fontSize: 15.sp,
                                decoration: TextDecoration.underline,
                                decorationColor: context.color.primary,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _register() async {
    final response = await viewModel.registerCommand.execute(onError: onError);
    response?.when(
      onSuccess: (profile) {
        _sendOtp();
      },
    );
  }

  void _validateStepByStep() async {
    final isEmailValidated = _emailKey.currentState?.isValid ?? false;
    final isPasswordValidated = _passwordKey.currentState?.isValid ?? false;
    final isConfirmPasswordValidated =
        _confirmPasswordKey.currentState?.isValid ?? false;
    final isNameValidated = _nameKey.currentState?.isValid ?? false;
    viewModel.setIsFormValidated(
      isEmailValidated &&
          isPasswordValidated &&
          isConfirmPasswordValidated &&
          isNameValidated &&
          viewModel.areTermsAccepted.value,
    );
  }

  void _sendOtp() async {
    context.pushDialog(
      routeName: AppRoutes.otpVerification.name,
      // useSafeArea: true,
      barrierDismissible: false,
      isFullScreenDialog: true,
      builder: (context) => OtpVerificationScreen(
        email: viewModel.email,
        type: OtpType.emailVerification,
        otpLength: 4,
        otpSentInitial: OtpSent(expiresInMinutes: 1),
        onVerified: (otp) {
          context.pop();
          context.pushNamed(AppRoutes.completeProfile.name);
        },
      ),
    );
  }
}
