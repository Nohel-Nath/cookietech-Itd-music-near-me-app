import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/presentation/modules/login/view_model/login_view_model.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_text_field.dart';
import 'package:music_near_me/app/presentation/shared/widget/password_text_field.dart';
import 'package:music_near_me/app/presentation/shared/widget/primary_button.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/routes/app_routes.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/utlis/field_validators.dart';


class GetStartedBottomSheet extends StatelessWidget {
  final LoginViewModel viewModel;
  final GlobalKey<FormFieldState<String>> emailKey;
  final GlobalKey<FormFieldState<String>> passwordKey;
  final VoidCallback onValidate;
  final Future<void> Function() onLogin;

  const GetStartedBottomSheet({
    super.key,
    required this.viewModel,
    required this.emailKey,
    required this.passwordKey,
    required this.onValidate,
    required this.onLogin,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 20.0,
              offset: const Offset(0, -8),
              spreadRadius: 0,
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 40.0,
              offset: const Offset(0, -16),
              spreadRadius: 0,
            ),
          ],
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.fromLTRB(dimen_24.w, dimen_20.h, dimen_24.w, dimen_32.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Enhanced handle bar
                Center(
                  child: Container(
                    width: 48.w,
                    height: 5.h,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(3.r),
                    ),
                  ),
                ),
                SizedBox(height: dimen_16.h),
                
                Container(
                  padding: EdgeInsets.symmetric(vertical: dimen_16.h),
                  child: Text(
                    'Get started with Parksight.',
                    style: context.textTheme.bodyLarge?.copyWith(
                      color: context.color.tertiary,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      height: 1.4,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: dimen_16.h),
                
                CustomFormField(
                  formFieldKey: emailKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  onChanged: (value) {
                    viewModel.onEmailChange(value);
                    onValidate();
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
                SizedBox(height: dimen_16.h),
                
                PasswordFormField(
                  formFieldKey: passwordKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  onChanged: (value) {
                    viewModel.onPasswordChange(value);
                    onValidate();
                  },
                  hintText: 'Password',
                  initialValue: viewModel.password,
                  borderColor: context.color.primary,
                  iconColor: context.color.primary,
                ),
                SizedBox(height: dimen_16.h),
                
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                      context.pushNamed(AppRoutes.forgotPassword.name);
                    },
                    child: Text(
                      'Forgot Password?',
                      style: context.textTheme.labelLarge?.copyWith(
                        decoration: TextDecoration.underline,
                        color: context.color.primary,
                        fontSize: 16.sp,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: dimen_40.h),

                MultiStateBuilder(
                  states: [
                    viewModel.isFormValidated,
                    viewModel.loginCommand,
                  ],
                  builder: (context, state, child) => SizedBox(
                    height: 56.h,
                    child: PrimaryLoadingButton(
                      isLoading: viewModel.loginCommand.isLoading,
                      enabled: viewModel.isFormValidated.value,
                      onPressed: () async {
                        await onLogin();
                      },
                    child: Text(
                      'Sign In',
                      style: context.textTheme.labelLarge?.copyWith(
                        color: Colors.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    ),
                  ),
                ),
                SizedBox(height: dimen_32.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
