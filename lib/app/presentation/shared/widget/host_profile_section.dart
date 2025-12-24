
import 'package:music_near_me/app/domain/model/host_profile.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:music_near_me/app/utlis/file_utils.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';

class HostProfileSection extends StatelessWidget {
  final HostProfile? hostProfile;
  final bool isLoading;
  final bool hasError;
  final String? title;
  final VoidCallback? onMessageTap;
  final bool showMessageButton;

  const HostProfileSection({
    super.key,
    this.hostProfile,
    this.isLoading = false,
    this.hasError = false,
    this.title,
    this.onMessageTap,
    this.showMessageButton = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if(title != null)...[
          Text(
            title!,
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 16.h),
        ],
        _buildContent(context),
      ],
    );
  }

  Widget _buildContent(BuildContext context) {
    // Show loading shimmer if loading
    if (isLoading) {
      return _buildShimmer(context);
    }

    // Hide section if error occurred or no profile
    if (hasError || hostProfile == null) {
      return const SizedBox.shrink();
    }

    final profile = hostProfile!;

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: context.color.outline.withAlpha(31),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Owner Header
          Row(
            children: [
              // Owner Avatar
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: context.color.primary.withValues(alpha: 0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                    BoxShadow(
                      color: context.color.primary.withValues(alpha: 0.1),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: 24.r,
                  backgroundColor: context.color.surfaceDim,
                  backgroundImage: profile.profileImageUrl?.isNotEmpty == true

                      ? NetworkImage(Fileutlis.getNetworkImagePath(profile.profileImageUrl ?? ''))
                      : null,
                  child: profile.profileImageUrl?.isNotEmpty != true
                      ? Icon(
                          Icons.person,
                          color: context.color.primary,
                          size: 24.w,
                        )
                      : null,
                ),
              ),
              SizedBox(width: 16.w),
              
              // Owner Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Owner Name
                    Text(
                      profile.displayName,
                      style: context.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: context.color.onSurface,
                      ),
                    ),
                    
                    // Joined Date
                    SizedBox(height: 4.h),
                    Text(
                      profile.formattedJoinedDate,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              
              // Contact Icon Buttons
              Row(
                children: [
                  // Call Icon Button
                  GestureDetector(
                    onTap: profile.phone != null 
                        ? () => _makePhoneCall(context, profile.phone!)
                        : null,
                    child: Container(
                      padding: EdgeInsets.all(8.w),
                      decoration: BoxDecoration(
                        color: profile.phone != null 
                            ? context.color.primary.withValues(alpha: 0.1)
                            : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(
                          color: profile.phone != null 
                              ? context.color.primary.withValues(alpha: 0.3)
                              : Colors.grey.shade300,
                          width: 1,
                        ),
                      ),
                      child: Icon(
                        Icons.phone,
                        color: profile.phone != null 
                            ? context.color.primary 
                            : Colors.grey.shade400,
                        size: 20.w,
                      ),
                    ),
                  ),
                  
                  // Message Icon Button - conditionally shown
                  if (showMessageButton) SizedBox(width: 8.w),
                  if (showMessageButton)
                    GestureDetector(
                      onTap: onMessageTap ?? () => _sendMessage(context, profile),
                      child: Container(
                        padding: EdgeInsets.all(8.w),
                        decoration: BoxDecoration(
                          color: context.color.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8.r),
                          border: Border.all(
                            color: context.color.primary.withValues(alpha: 0.3),
                            width: 1,
                          ),
                        ),
                        child: Icon(
                          Icons.message,
                          color: context.color.primary,
                          size: 20.w,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),

        ],
      ),
    );
  }

  Future<void> _sendMessage(BuildContext context, HostProfile profile) async {
    // TODO: Implement messaging functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Messaging functionality coming soon'),
      ),
    );
  }

  Widget _buildShimmer(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: context.color.outline.withAlpha(31),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // Avatar shimmer
          Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            child: Container(
              width: 48.w,
              height: 48.w,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            ),
          ),
          SizedBox(width: 16.w),
          
          // Content shimmer
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name shimmer
                Shimmer.fromColors(
                  baseColor: Colors.grey.shade300,
                  highlightColor: Colors.grey.shade100,
                  child: Container(
                    height: 16.h,
                    width: 120.w,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  ),
                ),
                SizedBox(height: 8.h),
                
                // Date shimmer
                Shimmer.fromColors(
                  baseColor: Colors.grey.shade300,
                  highlightColor: Colors.grey.shade100,
                  child: Container(
                    height: 14.h,
                    width: 100.w,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4.r),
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

  Future<void> _makePhoneCall(BuildContext context, String phoneNumber) async {
    try {
      final uri = Uri.parse('tel:$phoneNumber');
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      
      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Could not launch phone dialer'),
            backgroundColor: context.color.error,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error making phone call: ${e.toString()}'),
            backgroundColor: context.color.error,
          ),
        );
      }
    }
  }
}