
import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/core/exceptions/base_exception.dart';
import 'package:music_near_me/app/core/services/permission_manager.dart';
import 'package:music_near_me/app/presentation/modules/login/view_model/login_view_model.dart';
import 'package:music_near_me/app/presentation/modules/login/widgets/get_started_bottom_sheet.dart';
import 'package:music_near_me/app/presentation/shared/widget/primary_button.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/routes/app_routes.dart';
import 'package:music_near_me/app/utlis/auth_state_route_extension.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/data/datasource/remote/end_points.dart';
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/domain/model/auth_state.dart';
import 'package:music_near_me/app/utlis/log.dart';

import 'dart:io';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<StatefulWidget> createState() => _LoginScreenState();
}

class _LoginScreenState extends ScreenState<LoginScreen> {
  late final viewModel = factoryViewModel(() => LoginViewModel());
  final _emailKey = GlobalKey<FormFieldState<String>>();
  final _passwordKey = GlobalKey<FormFieldState<String>>();

  final GoogleSignIn _googleSignIn = GoogleSignIn(
    serverClientId:
        '344017834966-a8h89ltj35dvkla8m880mafntg3fp5b0.apps.googleusercontent.com', //web client id
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1E3A8A), // Lighter shade
              Color(0xFF0A2A5A), // Medium dark shade
              Color(0xFF041D3E), // Darkest shade (primary color)
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: dimen_24.w),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height - MediaQuery.of(context).padding.top - MediaQuery.of(context).padding.bottom,
                ),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Main Title
                      Padding(
                        padding: EdgeInsets.only(top: dimen_24.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Parking',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 42.sp,
                                fontWeight: FontWeight.w600,
                                height: 1.2,
                              ),
                            ),
                            Text(
                              'perfected',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 42.sp,
                                fontWeight: FontWeight.w600,
                                height: 1.2,
                              ),
                            ),
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'with ',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 42.sp,
                                      fontWeight: FontWeight.w600,
                                      height: 1.2,
                                    ),
                                  ),
                                  TextSpan(
                                    text: 'parksight',
                                    style: TextStyle(
                                      color: context.color.primary,
                                      fontSize: 42.sp,
                                      fontWeight: FontWeight.w600,
                                      height: 1.2,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Login Background Illustration
                      Expanded(
                        child: Center(
                          child: SvgPicture.asset(
                            AppAssets.loginBg,
                            width: 280.w,
                            height: 280.h,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),

                      // Get Started Button
                      PrimaryButton(
                        onPressed: () {
                          _showLoginBottomSheet(context);
                        },
                        child: Text(
                          'Get Started',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),

                      SizedBox(height: dimen_16.h),

                      // Don't have account - Register
                      Center(
                        child: GestureDetector(
                          onTap: () {
                            context.pushNamed(AppRoutes.registration.name);
                          },
                          child: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Don\'t have an account? ',
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.8),
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                TextSpan(
                                  text: 'Register Now',
                                  style: TextStyle(
                                    color: context.color.primary,
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),


                      SizedBox(height: dimen_24.h),

                      // Social Login Buttons
                      if (Platform.isIOS) ...[
                        // iOS: Show both Google and Apple buttons side by side
                        Row(
                          children: [
                            // Google Button
                            Expanded(
                              child: StateBuilder(
                                state: viewModel.googleLoginCommand,
                                builder: (context, state, child) => _buildSocialLoginButton(
                                  onTap: viewModel.googleLoginCommand.isLoading ? null : _loginWithGoggle,
                                  isLoading: viewModel.googleLoginCommand.isLoading,
                                  icon: AppAssets.iconsGoogle,
                                  label: 'Google',
                                ),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            // Apple Button
                            Expanded(
                              child: StateBuilder(
                                state: viewModel.appleLoginCommand,
                                builder: (context, state, child) => _buildSocialLoginButton(
                                  onTap: viewModel.appleLoginCommand.isLoading ? null : _loginWithApple,
                                  isLoading: viewModel.appleLoginCommand.isLoading,
                                  icon: AppAssets.iconsApple,
                                  label: 'Apple',
                                  isApple: true,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ] else ...[
                        // Android: Show only Google button
                        StateBuilder(
                          state: viewModel.googleLoginCommand,
                          builder: (context, state, child) => _buildSocialLoginButton(
                            onTap: viewModel.googleLoginCommand.isLoading ? null : _loginWithGoggle,
                            isLoading: viewModel.googleLoginCommand.isLoading,
                            icon: AppAssets.iconsGoogle,
                            label: 'Google',
                          ),
                        ),
                      ],

                      SizedBox(height: dimen_16.h),

                      // Terms and Privacy Policy
                      Center(
                        child: RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'By continuing, you agree to our ',
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.8),
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              TextSpan(
                                text: 'Terms and Conditions',
                                style: TextStyle(
                                  color: Color.lerp(context.color.primary, Colors.white, 0.3),
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                  decoration: TextDecoration.underline,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    // Navigate to Terms and Conditions web view
                                    context.pushNamed(AppRoutes.webView.name, extra: {
                                      'url': ApiRoutes.webview.termsOfService,
                                      'title': 'Terms and Conditions',
                                    });
                                  },
                              ),
                              TextSpan(
                                text: ' and ',
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.8),
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              TextSpan(
                                text: 'Privacy Policy',
                                style: TextStyle(
                                  color: Color.lerp(context.color.primary, Colors.white, 0.3),
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                  decoration: TextDecoration.underline,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    // Navigate to Privacy Policy web view
                                    context.pushNamed(AppRoutes.webView.name, extra: {
                                      'url': ApiRoutes.webview.privacyPolicy,
                                      'title': 'Privacy Policy',
                                    });
                                  },
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: dimen_32.h),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _loginWithGoggle() async {
    await _googleSignIn
        .signIn()
        .then((GoogleSignInAccount? account) async {
          if (account == null) {
            // User cancelled the login

            onError(
              BaseException(
                title: 'Sign In Failed',
                message: 'User cancelled the login',
              ),
            );
            return;
          }

          final auth = await account.authentication;
          if (auth.idToken == null) {
            onError(
              BaseException(
                title: 'Sign In Failed',
                message: 'Google Sign In failed, no ID token received',
              ),
            );
            return;
          }

          final response = await viewModel.loginWithGoogle(
            email: account.email,
            idToken: auth.idToken!,
          );

          response?.when(
            onSuccess: (value) {
              _routingWithAuthState(value);
            },
            onError: (Exception error, stack) {
              onError(error);
            },
          );
        })
        .catchError((dynamic error, StackTrace stackTrace) {
          Log.error('Google Sign In error: $error trace: $stackTrace');
          onError(
            BaseException(title: 'Sign In Failed', message: error.toString()),
          );
        });
  }

  Future<void> login() async {
    final response = await viewModel.loginCommand.execute(onError: onError);
    response?.when(
      onSuccess: (value) {
        _routingWithAuthState(value);
      },
    );
  }

  void _routingWithAuthState(AuthState state) async {
    if (state is Initial) {
      // Do nothing, waiting for auth check
      return;
    }

    if (state is Unauthenticated || state is AuthError) {
      showError();
      return;
    }

    /// if state is ProfileIncomplete and mounted
    if (state is ProfileIncomplete && mounted) {
      final routeName = state.routeName;

      if (routeName != null) {
        context.goNamed(routeName,extra: state.extra);
        return;
      }
    }

    final isAllPermissionsGranted =
        await PermissionManager.instance.isAllPermissionsGranted();

    //check mounted
    if (!isAllPermissionsGranted && mounted) {
      context.goNamed(AppRoutes.permission.name);
      return;
    }

    final routeName = state.routeName;

    if (routeName != null && mounted) {
      context.goNamed(routeName,extra: state.extra);
      return;
    }
  }


  void _validateStepByStep() async {
    final isEmailValidated = _emailKey.currentState?.isValid ?? false;
    final isPasswordValidated = _passwordKey.currentState?.isValid ?? false;
    viewModel.setIsFormValidated(isEmailValidated && isPasswordValidated);
  }

  void _showLoginBottomSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => GetStartedBottomSheet(
        viewModel: viewModel,
        emailKey: _emailKey,
        passwordKey: _passwordKey,
        onValidate: _validateStepByStep,
        onLogin: login,
      ),
    );
  }

  Widget _buildSocialLoginButton({
    required VoidCallback? onTap,
    required bool isLoading,
    required String icon,
    required String label,
    bool isApple = false,
  }) {
    return Container(
      height: 56.h,
      decoration: BoxDecoration(
        color: isApple ? Colors.black : Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 12.0,
            offset: const Offset(0, 4),
            spreadRadius: 0,
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 24.0,
            offset: const Offset(0, 8),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12.r),
          onTap: onTap,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (isLoading)
                  SizedBox(
                    width: 20.w,
                    height: 20.h,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        isApple ? Colors.white : Colors.grey,
                      ),
                    ),
                  )
                else
                  SvgPicture.asset(
                    icon,
                    width: 24.w,
                    height: 24.h,
                  ),
                SizedBox(width: 12.w),
                Text(
                  label,
                  style: TextStyle(
                    color: isApple ? Colors.white : Colors.black,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _loginWithApple() async {
    try {
      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );



      if (credential.identityToken == null) {
        onError(
          BaseException(
            title: 'Sign In Failed',
            message: 'Apple Sign In failed, no identity token received',
          ),
        );
        return;
      }

      final response = await viewModel.loginWithApple(
        email: credential.email ?? '',
        idToken: credential.identityToken!,
        givenName: credential.givenName ?? '',
        familyName: credential.familyName ?? '',
      );

      response?.when(
        onSuccess: (value) {
          _routingWithAuthState(value);
        },
        onError: (Exception error, stack) {
          onError(error);
        },
      );
    } catch (error) {
      Log.error('Apple Sign In error: $error');
      onError(
        BaseException(
          title: 'Sign In Failed',
          message: error.toString(),
        ),
      );
    }
  }
}
