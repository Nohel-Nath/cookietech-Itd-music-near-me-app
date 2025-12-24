import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/core/services/permission_manager.dart'
    show PermissionManager;
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/presentation/modules/permission/model/permission_step.dart';
import 'package:music_near_me/app/presentation/modules/permission/view_model/permission_view_model.dart'
    show PermissionViewModel;
import 'package:music_near_me/app/presentation/shared/widget/loader.dart';
import 'package:music_near_me/app/presentation/shared/widget/primary_button.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/routes/app_routes.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class PermissionScreen extends StatefulWidget {
  const PermissionScreen({super.key});

  @override
  State<PermissionScreen> createState() => _PermissionScreenState();
}

class _PermissionScreenState extends ScreenState<PermissionScreen> {
  late final viewModel = factoryViewModel(() => PermissionViewModel());
  late final _permissionManager = PermissionManager.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: dimen_24.w),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight:
                    MediaQuery.of(context).size.height -
                    MediaQuery.of(context).padding.top -
                    MediaQuery.of(context).padding.bottom,
              ),
              child: StateBuilder(
                state: viewModel.currentStep,
                builder: (context, currentStep, _) {
                  if (currentStep == null) {
                    return const Center(child: Loader(size: 20));
                  }
                  switch (currentStep) {
                    case PermissionStep.location:
                      return _buildLocationPermission(context);
                    case PermissionStep.notification:
                      return _buildNotificationPermission(context);
                  }
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLocationPermission(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildIcon(AppAssets.icLocationMarker),
        SizedBox(height: dimen_40.h),
        _buildText(
          'What is Your Location?',
          'We need to know your location in order to suggest nearby services.',
        ),
        SizedBox(height: dimen_40.h),
        PrimaryButton(
          text: 'Allow Location Access',
          onPressed: () async {
            final granted = await _permissionManager.requestLocationPermission(
              context: context,
            );
            if (granted) {
              final isNotificationPermissionEnabled = await _permissionManager
                  .isNotificationPermissionGranted();

              if (isNotificationPermissionEnabled) {
                _navigateToNextScreen();
              } else {
                viewModel.onLocationPermissionGranted();
              }
            }
          },
        ),
        SizedBox(height: dimen_20.h),
        TextButton(
          onPressed: () async {
            // Skip location permission and check notification permission
            final isNotificationPermissionEnabled = await _permissionManager
                .isNotificationPermissionGranted();

            if (isNotificationPermissionEnabled) {
              _navigateToNextScreen();
            } else {
              viewModel.onLocationPermissionGranted();
            }
          },
          child: Text(
            'Skip for Now',
            style: TextStyle(
              color: context.color.primary,
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNotificationPermission(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildIcon(AppAssets.icNotification),
        SizedBox(height: dimen_40.h),
        _buildText(
          'Enable Notification Access',
          'Enable notifications to receive real-time updates.',
        ),
        SizedBox(height: dimen_40.h),
        PrimaryButton(
          text: 'Allow Notification',
          onPressed: () async {
            final granted = await _permissionManager
                .requestNotificationPermission(context: context);

            if (granted) {
              viewModel.onNotificationPermissionGranted();
            }
            _navigateToNextScreen();
          },
        ),
        SizedBox(height: dimen_20.h),
        TextButton(
          onPressed: () {
            // Skip notification permission and navigate to next screen
            _navigateToNextScreen();
          },
          child: Text(
            'Skip for Now',
            style: TextStyle(
              color: context.color.primary,
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildIcon(String asset) {
    return CircleAvatar(
      radius: 60.r,
      backgroundColor: context.color.primary.withAlpha(25),
      child: SvgPicture.asset(
        asset,
        width: 60.w,
        height: 60.h,
        colorFilter: ColorFilter.mode(context.color.primary, BlendMode.srcIn),
      ),
    );
  }

  Widget _buildText(String title, String subtitle) {
    return Column(
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: context.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: dimen_16.h),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: context.textTheme.bodyLarge?.copyWith(
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  void _navigateToNextScreen() async {
    final profile = await viewModel.getProfile();

    if (profile.isDriver) {
      context.goNamed(AppRoutes.driverHome.name);
    } else {
      context.goNamed(AppRoutes.hostHome.name);
    }
  }
}
