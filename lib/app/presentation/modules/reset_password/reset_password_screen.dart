  
import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/presentation/modules/reset_password/view_model/reset_password_view_model.dart';
import 'package:music_near_me/app/presentation/modules/reset_password/widget/reset_password_success_dialog.dart';
import 'package:music_near_me/app/presentation/shared/models/reset_password_extra.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_app_bar.dart';
import 'package:music_near_me/app/presentation/shared/widget/loader.dart';
import 'package:music_near_me/app/presentation/shared/widget/password_text_field.dart';
import 'package:music_near_me/app/presentation/shared/widget/primary_button.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/routes/app_routes.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/utlis/field_validators.dart';
import 'package:music_near_me/app/utlis/log.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:go_router/go_router.dart';

class ResetPasswordScreen extends StatefulWidget {
  final ResetPasswordExtra extra;

  const ResetPasswordScreen({required this.extra, super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ScreenState<ResetPasswordScreen> {
  late final viewModel = factoryViewModel(() => ResetPasswordViewModel());
  final _newPasswordKey = GlobalKey<FormFieldState<String>>();
  final _confirmPasswordKey = GlobalKey<FormFieldState<String>>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.surface,
      appBar: CustomAppBar(backgroundColor: context.color.surface),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: dimen_24.w,
          vertical: dimen_40.h,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              context.localized.resetPasswordTitle,
              style: context.textTheme.headlineLarge,
            ),
            SizedBox(height: dimen_16.h),
            Text(
              context.localized.resetPasswordDescription,
              style: context.textTheme.bodyLarge?.copyWith(color: Colors.grey),
            ),
            SizedBox(height: dimen_40.h),
            PasswordFormField(
              formFieldKey: _newPasswordKey,
              onChanged: (value) {
                viewModel.onNewPasswordChange(value);
                _newPasswordKey.currentState?.validate();
                _validateStepByStep();
              },
              initialValue: viewModel.newPassword,
              hintText: context.localized.newPassword,
              validator: FieldValidators.compose([
                FieldValidators.required(),
                FieldValidators.minLength(8),
                FieldValidators.password(),
              ]),
            ),
            SizedBox(height: dimen_16.h),
            PasswordFormField(
              formFieldKey: _confirmPasswordKey,
              onChanged: (value) {
                viewModel.onConfirmPasswordChange(value);
                _confirmPasswordKey.currentState?.validate();
                _validateStepByStep();
              },
              initialValue: viewModel.confirmPassword,
              hintText: context.localized.confirmPassword,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Confirm password is required';
                }
                if (viewModel.newPassword.isEmpty) {
                  return 'Please enter new password first';
                }
                if (value != viewModel.newPassword) {
                  return 'Passwords do not match';
                }
                return null;
              },
            ),
            SizedBox(height: dimen_40.h),
            StateBuilder(
              state: viewModel.isFormValidated,
              builder: (context, state, child) {
                Log.debug(
                  'Button enabled state: ${viewModel.isFormValidated.value}',
                );
                return PrimaryLoadingButton(
                  isLoading: viewModel.resetPasswordCommand.isLoading,
                  enabled: viewModel.isFormValidated.value,
                  onPressed: _resetPassword,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        context.localized.resetPassword,
                        style: context.textTheme.labelLarge?.copyWith(
                          color: Colors.white,
                          fontSize: dimen_16.sp,
                        ),
                      ),
                      SizedBox(width: dimen_8.w),
                      StateBuilder(
                        state: viewModel.resetPasswordCommand,
                        builder:
                            (context, state, child) =>
                                viewModel.resetPasswordCommand.isLoading
                                    ? const Loader(size: dimen_20)
                                    : const SizedBox(),
                      ),
                    ],
                  ),
                );
              },
            ),
            // const Spacer(),
          ],
        ),
      ),
    );
  }

  Future<void> _resetPassword() async {
    final response = await viewModel.resetPassword(
      email: widget.extra.email,
      otpCode: widget.extra.otpCode,
    );
    response?.when(
      onSuccess: (value) {
        _showSuccessDialog();
      },
      onError: (error, stackTrace) {
        if (context.mounted) {
          onError(error);
        }
      },
    );
  }

  void _showSuccessDialog() async {
    await showDialog<void>(
      context: context,
      builder:
          (context) => ResetPasswordSuccessDialog(
            onLogin: () {
              context.pop();
              context.goNamed(AppRoutes.login.name);
            },
          ),
    );
  }

  void _validateStepByStep() async {
    final isNewPasswordValidated =
        _newPasswordKey.currentState?.isValid ?? false;
    final isConfirmPasswordValidated =
        _confirmPasswordKey.currentState?.isValid ?? false;
    viewModel.setIsFormValidated(
      isNewPasswordValidated && isConfirmPasswordValidated,
    );
  }
}
