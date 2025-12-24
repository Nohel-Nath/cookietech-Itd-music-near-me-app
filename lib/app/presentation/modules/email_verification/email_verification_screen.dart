
import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/domain/model/otp.dart';
import 'package:music_near_me/app/presentation/modules/email_verification/view_model/email_verification_view_model.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_app_bar.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_text_field.dart';
import 'package:music_near_me/app/presentation/shared/widget/loader.dart';
import 'package:music_near_me/app/presentation/shared/widget/primary_button.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/routes/app_routes.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/utlis/field_validators.dart';
import 'package:music_near_me/app/utlis/route_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:music_near_me/app/presentation/modules/otp_verification/otp_verification_screen.dart';


class EmailVerificationScreen extends StatefulWidget {
  final String email;

  const EmailVerificationScreen({super.key, required this.email});

  @override
  State<EmailVerificationScreen> createState() =>
      _EmailVerificationScreenState();
}

class _EmailVerificationScreenState
    extends ScreenState<EmailVerificationScreen> {
  late final viewModel = factoryViewModel(() => EmailVerificationViewModel());
  final formKey = GlobalKey<FormState>();
  final emailKey = GlobalKey<FormFieldState<String>>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.surface,
      resizeToAvoidBottomInset: true,
      appBar: const CustomAppBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: dimen_24.w),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: dimen_32.h),
              Text(
                'Verify your email',
                style: context.textTheme.headlineLarge,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: dimen_30.h),
              CustomFormField(
                key: emailKey,
                readOnly: true,
                initialValue: widget.email,
                prefixIcon: Icon(
                  Icons.email_outlined,
                  color: context.color.outline,
                ),
                keyboardType: TextInputType.emailAddress,
                hintText: 'Email',
                validator: FieldValidators.compose([
                  FieldValidators.required(),
                  FieldValidators.email(),
                ]),
              ),
              SizedBox(height: dimen_24.h),
              StateBuilder(
                state: viewModel.sendOtpCommand,
                builder: (context, state, child) {
                  return PrimaryButton(
                    onPressed: _sendOtp,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Send OTP',
                          style: context.textTheme.labelLarge?.copyWith(
                            color: Colors.white,
                            fontSize: dimen_16.sp,
                          ),
                        ),
                        SizedBox(width: dimen_8.w),
                        if (viewModel.sendOtpCommand.isLoading)
                          const Loader(size: dimen_20),
                      ],
                    ),
                  );
                },
              ),
              SizedBox(height: dimen_24.h),
              GestureDetector(
                onTap: () {
                  viewModel.logout();
                  context.goNamed(AppRoutes.login.name);
                },
                child: Text(
                  'Want to use another account',
                  textAlign: TextAlign.center,
                  style: context.textTheme.bodyLarge?.copyWith(
                    fontSize: dimen_16.sp,
                    color: context.color.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _sendOtp() async {
    if (formKey.currentState?.validate() ?? false) {
      final result = await viewModel.sendOtp(email: widget.email);
      result?.when(
        onSuccess: (value) {
          context.pushDialog(
            routeName: AppRoutes.otpVerification.name,
            // useSafeArea: true,
            barrierDismissible: false,
            isFullScreenDialog: true,
            builder:
                (context) => OtpVerificationScreen(
                  email: widget.email,
                  type: OtpType.emailVerification,
                  otpLength: 4,
                  otpSentInitial: value,
                  onVerified: (otp) {
                    context.pop();
                    context.pushNamed(AppRoutes.completeProfile.name);
                  },
                  // resend: () async {
                  //   return await viewModel.sendOtpCommand.execute();
                  // },
                ),
          );
        },
      );
    }
  }
}
