import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/core/constants/app_constants.dart';
import 'package:music_near_me/app/domain/model/gender.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/presentation/modules/profile/view_model/profile_view_model.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/routes/app_routes.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/utlis/file_utils.dart';
import 'package:music_near_me/app/utlis/log.dart';
import 'package:music_near_me/app/data/datasource/remote/end_points.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ScreenState<ProfileScreen> {
  late final viewModel = factoryViewModel(() => ProfileViewModel());

  @override
  void initState() {
    viewModel.loadProfileCommand.executeOnce();
    Log.debug('ProfileScreen initState');
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return StateBuilder(
      state: viewModel.loadProfileCommand,
      builder: (_, profile, _) {
        return Scaffold(
          backgroundColor: context.color.surface,
          body: SafeArea(
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(vertical: 16.h),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: _buildProfileHeaderCard(context, profile),
                  ),
                  SizedBox(height: 24.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: _buildProfileOptionsCard(context, profile),
                  ),
                  SizedBox(height: 32.h),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildProfileHeaderCard(BuildContext context, Profile? profile) {
    return Container(
      width: double.infinity,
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
      padding: EdgeInsets.all(24.w),
      child: Column(
        children: [
          _buildEnhancedAvatar(context, profile),
          SizedBox(height: 20.h),
          Text(
            _displayName(profile),
            style: context.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: context.color.onSurface,
              fontSize: 24.sp,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8.h),
          if (profile?.email != null)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: context.color.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Text(
                profile!.email,
                style: context.textTheme.bodyLarge?.copyWith(
                  color: context.color.primary,
                  fontWeight: FontWeight.w500,
                  fontSize: 16.sp,
                ),
              ),
            ),
          SizedBox(height: 16.h),
          _buildRoleBadge(context, profile),
        ],
      ),
    );
  }

  String _displayName(Profile? profile) {
    if (profile == null) return '';
    final full = profile.name.trim();
    return full.isEmpty ? profile.email : full;
  }

  Widget _buildEnhancedAvatar(BuildContext context, Profile? profile) {
    final double radius = 60.r;

    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [
            context.color.primary.withValues(alpha: 0.2),
            context.color.primary.withValues(alpha: 0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: context.color.primary.withValues(alpha: 0.2),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: EdgeInsets.all(4.w),
      child: _buildAvatar(context, profile, radius),
    );
  }

  Widget _buildAvatar(BuildContext context, Profile? profile, double radius) {
    if (profile == null) {
      return CircleAvatar(
        radius: radius,
        backgroundColor: Colors.grey.shade300,
        child: Icon(Icons.person, size: radius, color: Colors.grey.shade600),
      );
    }

    final String? imageUrl = profile.profileImageUrl;
    if (imageUrl != null && imageUrl.isNotEmpty) {
      // Use Fileutlis to get the complete network image path
      final String fullImageUrl = Fileutlis.getNetworkImagePath(imageUrl);
      final String fallback = _genderAvatarAsset(profile.gender);
      return _NetworkAvatar(
        url: fullImageUrl,
        radius: radius,
        fallbackAsset: fallback,
      );
    }

    // Fallback by gender when no profile image is set
    final String genderAsset = _genderAvatarAsset(profile.gender);
    return CircleAvatar(
      radius: radius,
      backgroundColor: Colors.grey.shade300,
      child: ClipOval(
        child: SvgPicture.asset(
          genderAsset,
          width: radius * 2,
          height: radius * 2,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  String _genderAvatarAsset(Gender gender) {
    switch (gender) {
      case Gender.male:
        return AppAssets.icProfile; // replace with male avatar if available
      case Gender.female:
        return AppAssets.icProfile; // replace with female avatar if available
      case Gender.other:
        return AppAssets.icProfile;
    }
  }

  Widget _buildRoleBadge(BuildContext context, Profile? profile) {
    if (profile?.role == null) return const SizedBox.shrink();

    final isHost = profile!.role == UserRole.host;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isHost
              ? [const Color(0xFF6366F1), const Color(0xFF8B5CF6)]
              : [const Color(0xFF10B981), const Color(0xFF059669)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: (isHost ? const Color(0xFF6366F1) : const Color(0xFF10B981))
                .withValues(alpha: 0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isHost ? Icons.home_work : Icons.directions_car,
            color: Colors.white,
            size: 16.sp,
          ),
          SizedBox(width: 6.w),
          Text(
            isHost ? 'Host' : 'Driver',
            style: context.textTheme.bodyMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 14.sp,
            ),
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

  Widget _buildProfileOptionsCard(BuildContext context, Profile? profile) {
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
          _buildEnhancedOptionTile(
            context,
            icon: Icons.swap_horiz,
            title: profile?.role == UserRole.host
                ? 'Switch to driver'
                : 'Switch to host',
            subtitle: 'Change your current role',
            onTap: () {
              viewModel.switchRoleCommand.execute(
                onLoading: (value) {
                  if (value) {
                    showLoading(lottieAsset: AppAssets.jsonSwitch);
                  } else {
                    hideLoading();
                  }
                },
                onSuccess: (value) {
                  if (value == UserRole.host) {
                    context.goNamed(AppRoutes.hostHome.name);
                  } else {
                    context.goNamed(AppRoutes.driverHome.name);
                  }
                },
              );
            },
            isFirst: true,
          ),
          _buildDivider(),
          _buildEnhancedOptionTile(
            context,
            icon: Icons.person_outline,
            title: 'Your profile',
            subtitle: 'Manage your personal information',
            onTap: () async {
              context
                  .pushNamed(AppRoutes.editProfile.name, extra: profile)
                  .then((value) {
                    // Refresh profile after returning from edit profile
                    viewModel.loadProfileCommand.execute();
                  });
            },
          ),
          _buildDivider(),
          // Show payout for hosts, payment methods for drivers
          if (profile?.role == UserRole.host)
            _buildEnhancedOptionTile(
              context,
              icon: Icons.account_balance_wallet,
              title: 'Payout',
              subtitle: 'Manage your earnings and payouts',
              onTap: () {
                context.pushNamed(
                  AppRoutes.webView.name,
                  extra: {
                    'url': ApiRoutes.webview.hostWallet,
                    'title': 'Payout Dashboard',
                  },
                );
              },
            )
          else
            _buildEnhancedOptionTile(
              context,
              icon: Icons.payment,
              title: 'Payment Methods',
              subtitle: 'Manage your payment options',
              onTap: () {
                context.pushNamed(
                  AppRoutes.paymentMethodFromSetting.name,
                  extra: {'fromSettings': true},
                );
              },
            ),
          _buildDivider(),
          _buildEnhancedOptionTile(
            context,
            icon: Icons.settings_outlined,
            title: 'Settings',
            subtitle: 'App preferences and configurations',
            onTap: () {
              context.pushNamed(AppRoutes.settings.name);
            },
          ),
          _buildDivider(),
          _buildEnhancedOptionTile(
            context,
            icon: Icons.help_outline,
            title: 'Help Center',
            subtitle: 'Get support and find answers',
            onTap: () {
              context.pushNamed(AppRoutes.helpCenter.name);
            },
          ),
          _buildDivider(),
          _buildEnhancedOptionTile(
            context,
            icon: Icons.privacy_tip_outlined,
            title: 'Privacy Policy',
            subtitle: 'Read our privacy terms',
            onTap: () {
              context.pushNamed(
                AppRoutes.webView.name,
                extra: {
                  'url': AppConstants.privacyPolicyUrl,
                  'title': 'Privacy Policy',
                },
              );
            },
          ),
          _buildDivider(),
          _buildEnhancedOptionTile(
            context,
            icon: Icons.logout,
            title: 'Log out',
            subtitle: 'Sign out of your account',
            onTap: () {
              viewModel.logout();
              context.goNamed(AppRoutes.login.name);
            },
            isLast: true,
            isDestructive: true,
          ),
        ],
      ),
    );
  }
}

class _NetworkAvatar extends StatelessWidget {
  final String url;
  final double radius;
  final String fallbackAsset;

  const _NetworkAvatar({
    required this.url,
    required this.radius,
    required this.fallbackAsset,
  });

  @override
  Widget build(BuildContext context) {
    final double size = radius * 2;
    return CircleAvatar(
      radius: radius,
      backgroundColor: Colors.grey.shade300,
      child: ClipOval(
        child: Image.network(
          url,
          width: size,
          height: size,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) {
              return child; // Image loaded successfully
            }
            // Show loading indicator
            return Center(
              child: SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  value: loadingProgress.expectedTotalBytes != null
                      ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                      : null,
                ),
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            // Show fallback on error
            return SvgPicture.asset(
              fallbackAsset,
              width: size,
              height: size,
              fit: BoxFit.cover,
            );
          },
        ),
      ),
    );
  }
}
