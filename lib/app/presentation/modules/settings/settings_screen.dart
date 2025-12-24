
import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/presentation/modules/settings/view_model/settings_view_model.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_app_bar.dart';
import 'package:music_near_me/app/presentation/shared/widget/decision_dialog.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/routes/app_routes.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<StatefulWidget> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ScreenState<SettingsScreen> {
  late final SettingsViewModel viewModel = factoryViewModel(
    () => SettingsViewModel(),
  );

  bool _isLocationPermissionGranted = false;
  bool _isNotificationPermissionGranted = false;

  @override
  void initState() {
    super.initState();
    _checkPermissions();
  }

  Future<void> _checkPermissions() async {
    final locationStatus = await Permission.location.status;
    final notificationStatus = await Permission.notification.status;
    
    if (mounted) {
      setState(() {
        _isLocationPermissionGranted = locationStatus.isGranted;
        _isNotificationPermissionGranted = notificationStatus.isGranted;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.surface,
      appBar: CustomAppBar(
        backgroundColor: context.color.surface,
        title: 'Settings',
        showBackButton: true,
        centerTitle: true,
        onBack: () => Navigator.of(context).pop(),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.symmetric(vertical: 16.h),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: _buildSettingsOptionsCard(context),
              ),
              SizedBox(height: 32.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingsOptionsCard(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildPermissionTile(
            context,
            icon: Icons.notifications_outlined,
            title: 'Notification Settings',
            subtitle: _isNotificationPermissionGranted 
                ? 'Notifications are enabled'
                : 'Notifications are disabled',
            isGranted: _isNotificationPermissionGranted,
            onTap: () => _handleNotificationPermission(context),
            isFirst: true,
          ),
          _buildDivider(),
          _buildPermissionTile(
            context,
            icon: Icons.location_on_outlined,
            title: 'Location Settings',
            subtitle: _isLocationPermissionGranted 
                ? 'Location access is enabled'
                : 'Location access is disabled',
            isGranted: _isLocationPermissionGranted,
            onTap: () => _handleLocationPermission(context),
          ),
          _buildDivider(),
          StateBuilder(
            state: viewModel.deleteAccountCommand,
            builder: (context, _, __) {
              return _buildEnhancedOptionTile(
                context,
                icon: Icons.delete_forever,
                title: 'Delete Account',
                subtitle: 'Permanently remove your account and data',
                onTap: () => _showDeleteAccountConfirmation(context),
                isLast: true,
                isDestructive: true,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildEnhancedOptionTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    bool isFirst = false,
    bool isLast = false,
    bool isDestructive = false,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.vertical(
          top: isFirst ? Radius.circular(20.r) : Radius.zero,
          bottom: isLast ? Radius.circular(20.r) : Radius.zero,
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          child: Row(
            children: [
              Container(
                width: 48.w,
                height: 48.h,
                decoration: BoxDecoration(
                  color: isDestructive
                      ? Colors.red.withValues(alpha: 0.1)
                      : context.color.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(
                  icon,
                  color: isDestructive ? Colors.red : context.color.primary,
                  size: 24.sp,
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: isDestructive
                            ? Colors.red
                            : context.color.onSurface,
                        fontSize: 18.sp,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      subtitle,
                      style: context.textTheme.bodyMedium?.copyWith(
                        color: context.color.onSurface.withValues(alpha: 0.6),
                        fontSize: 14.sp,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: context.color.onSurface.withValues(alpha: 0.4),
                size: 20.sp,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Divider(
        height: 1,
        thickness: 1,
        color: Colors.grey.withValues(alpha: 0.1),
      ),
    );
  }

  Widget _buildPermissionTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isGranted,
    required VoidCallback onTap,
    bool isFirst = false,
    bool isLast = false,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.vertical(
          top: isFirst ? Radius.circular(20.r) : Radius.zero,
          bottom: isLast ? Radius.circular(20.r) : Radius.zero,
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          child: Row(
            children: [
              Container(
                width: 48.w,
                height: 48.h,
                decoration: BoxDecoration(
                  color: isGranted
                      ? Colors.green.withValues(alpha: 0.1)
                      : Colors.orange.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(
                  icon,
                  color: isGranted ? Colors.green : Colors.orange,
                  size: 24.sp,
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: context.color.onSurface,
                        fontSize: 18.sp,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      subtitle,
                      style: context.textTheme.bodyMedium?.copyWith(
                        color: isGranted 
                            ? Colors.green.shade700
                            : Colors.orange.shade700,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 32.w,
                height: 32.h,
                decoration: BoxDecoration(
                  color: isGranted 
                      ? Colors.green.withValues(alpha: 0.1)
                      : Colors.orange.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isGranted 
                        ? Colors.green.withValues(alpha: 0.3)
                        : Colors.orange.withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
                child: isGranted 
                    ? Icon(
                        Icons.check,
                        color: Colors.green.shade700,
                        size: 18.sp,
                      )
                    : Icon(
                        Icons.close,
                        color: Colors.orange.shade700,
                        size: 18.sp,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _handleNotificationPermission(BuildContext context) async {
    if (_isNotificationPermissionGranted) {
      // Show dialog to explain how to disable notifications
      _showPermissionDialog(
        context,
        title: 'Notification Settings',
        message: 'Notifications are currently enabled. To disable them, go to your device Settings > Apps > Park Sight > Notifications.',
        isGranted: true,
        permissionType: 'notifications',
      );
    } else {
      // Store context before async operation
      final currentContext = context;
      // Request notification permission
      final status = await Permission.notification.request();
      if (mounted) {
        setState(() {
          _isNotificationPermissionGranted = status.isGranted;
        });
        
        if (status.isGranted) {
          if (mounted) {
            // ignore: use_build_context_synchronously
            ScaffoldMessenger.of(currentContext).showSnackBar(
              const SnackBar(
                content: Text('Notification permission granted!'),
                backgroundColor: Colors.green,
              ),
            );
          }
        } else if (status.isPermanentlyDenied) {
          if (mounted) {
            // ignore: use_build_context_synchronously
            // ignore: use_build_context_synchronously
            _showPermissionDialog(
              currentContext,
              title: 'Notification Permission Required',
              message: 'Notification permission has been permanently denied. Please enable it in your device settings.',
              isGranted: false,
              permissionType: 'notifications',
              showOpenSettings: true,
            );
          }
        }
      }
    }
  }

  Future<void> _handleLocationPermission(BuildContext context) async {
    if (_isLocationPermissionGranted) {
      // Show dialog to explain how to disable location
      _showPermissionDialog(
        context,
        title: 'Location Settings',
        message: 'Location access is currently enabled. To disable it, go to your device Settings > Apps > Park Sight > Permissions > Location.',
        isGranted: true,
        permissionType: 'location',
      );
    } else {
      // Store context before async operation
      final currentContext = context;
      // Request location permission
      final status = await Permission.location.request();
      if (mounted) {
        setState(() {
          _isLocationPermissionGranted = status.isGranted;
        });
        
        if (status.isGranted) {
          if (mounted) {
            // ignore: use_build_context_synchronously
            ScaffoldMessenger.of(currentContext).showSnackBar(
              const SnackBar(
                content: Text('Location permission granted!'),
                backgroundColor: Colors.green,
              ),
            );
          }
        } else if (status.isPermanentlyDenied) {
          if (mounted) {
            // ignore: use_build_context_synchronously
            // ignore: use_build_context_synchronously
            _showPermissionDialog(
              currentContext,
              title: 'Location Permission Required',
              message: 'Location permission has been permanently denied. Please enable it in your device settings to find nearby parking spots.',
              isGranted: false,
              permissionType: 'location',
              showOpenSettings: true,
            );
          }
        }
      }
    }
  }

  void _showPermissionDialog(
    BuildContext context, {
    required String title,
    required String message,
    required bool isGranted,
    required String permissionType,
    bool showOpenSettings = false,
  }) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          title,
          style: context.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              message,
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.color.onSurface.withValues(alpha: 0.7),
              ),
            ),
            if (permissionType == 'location') ...[
              SizedBox(height: 12.h),
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: context.color.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(
                    color: context.color.primary.withValues(alpha: 0.2),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.location_on,
                      color: context.color.primary,
                      size: 18.sp,
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: Text(
                        'Location access is required for finding nearby parking spots',
                        style: context.textTheme.bodySmall?.copyWith(
                          color: context.color.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
        actions: [
          if (showOpenSettings)
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                openAppSettings();
              },
              child: Text(
                'Open Settings',
                style: TextStyle(
                  color: context.color.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Got it',
              style: TextStyle(
                color: context.color.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showDeleteAccountConfirmation(BuildContext context) async {
    final shouldDelete = await context.showDecisionDialog(
      title: 'Delete Account',
      description:
          'Are you sure you want to delete your account? This action cannot be undone and you will lose all your data.',
      positiveButtonText: 'Delete',
      negativeButtonText: 'Cancel',
      isDestructive: true,
      onPositivePressed: () {},
      onNegativePressed: () {},
    );

    if (shouldDelete == true && mounted) {
      await _deleteAccount();
    }
  }

  Future<void> _deleteAccount() async {
    final result = await viewModel.deleteAccountCommand.execute(
      onLoading: (isLoading) {
        if (isLoading) {
          showLoading(lottieAsset: AppAssets.jsonParkSightLoader);
        } else {
          hideLoading();
        }
      },
      onError: (error) {
        hideLoading();
        onError(error);
      },
    );

    result?.when(
      onSuccess: (_) {
        hideLoading();
        if (mounted) {
          // Show success message
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('Account deleted successfully'),
              backgroundColor: context.color.primary,
            ),
          );
          viewModel.logout();
          // Navigate to login screen and clear navigation stack
          context.goNamed(
            AppRoutes.splash.name,
          ); // Assuming root route leads to login
        }
      },
    );
  }
}
