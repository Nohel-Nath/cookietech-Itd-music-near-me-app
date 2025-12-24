
import 'package:music_near_me/app/core/constants/app_constants.dart';
import 'package:music_near_me/app/presentation/modules/help_center/model/contact_option.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactUsTab extends StatefulWidget {
  const ContactUsTab({super.key});

  @override
  State<ContactUsTab> createState() => _ContactUsTabState();
}

class _ContactUsTabState extends State<ContactUsTab> {
  int _expandedContactIndex = -1; // No contact item expanded by default

  static const List<ContactOption> _contactOptions = [
    ContactOption(
      type: ContactType.customerService,
      title: 'Customer Service',
      icon: AppAssets.icCustomerService,
      description: 'Get help from our customer support team',
      action: 'Contact Support',
    ),
    // ContactOption(
    //   type: ContactType.whatsapp,
    //   title: 'WhatsApp',
    //   icon: AppAssets.icWhatsapp,
    //   description: 'Chat with us on WhatsApp',
    //   action: 'Open WhatsApp',
    //   phoneNumber: AppConstants.whatsappPhoneNumber,
    // ),
    ContactOption(
      type: ContactType.website,
      title: 'Website',
      icon: AppAssets.icWebsite,
      description: 'Visit our official website',
      action: 'Visit Website',
    ),
    ContactOption(
      type: ContactType.facebook,
      title: 'Facebook',
      icon: AppAssets.icFacebook,
      description: 'Follow us on Facebook',
      action: 'Open Facebook',
    ),
    // ContactOption(
    //   type: ContactType.tiktok,
    //   title: 'TikTok',
    //   icon: AppAssets.icTiktok,
    //   description: 'Follow us on TikTok',
    //   action: 'Open TikTok',
    // ),
    ContactOption(
      type: ContactType.instagram,
      title: 'Instagram',
      icon: AppAssets.icInstagram,
      description: 'Follow us on Instagram',
      action: 'Open Instagram',
    ),
    ContactOption(
      type: ContactType.linkedin,
      title: 'LinkedIn',
      icon: AppAssets.icLinkedin,
      description: 'Follow us on LinkedIn',
      action: 'Open LinkedIn',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            context.color.surface,
            context.color.surface.withValues(alpha: 0.95),
          ],
        ),
      ),
      child: SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Contact Options
            ..._contactOptions.asMap().entries.map((entry) {
              final index = entry.key;
              final option = entry.value;
              final isExpanded = index == _expandedContactIndex;

              return Container(
                margin: EdgeInsets.only(bottom: 16.h),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white,
                      Colors.white.withValues(alpha: 0.95),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: isExpanded
                        ? context.color.primary.withValues(alpha: 0.3)
                        : context.color.outline.withValues(alpha: 0.15),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: isExpanded
                          ? context.color.primary.withValues(alpha: 0.1)
                          : Colors.black.withValues(alpha: 0.04),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                    BoxShadow(
                      color: isExpanded
                          ? context.color.primary.withValues(alpha: 0.05)
                          : Colors.black.withValues(alpha: 0.02),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: ExpansionTile(
                  tilePadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
                  childrenPadding: EdgeInsets.only(bottom: 16.h),
                  leading: Container(
                    width: 48.w,
                    height: 48.h,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          context.color.primary.withValues(alpha: 0.1),
                          context.color.tertiary.withValues(alpha: 0.05),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: context.color.primary.withValues(alpha: 0.2),
                        width: 1,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(12.w),
                      child: SvgPicture.asset(
                        option.icon,
                        height: 24.w,
                        width: 24.w,
                        colorFilter: ColorFilter.mode(
                          context.color.primary,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                  title: Text(
                    option.title,
                    style: context.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: context.color.tertiary,
                      fontSize: 16.sp,
                    ),
                  ),
                  trailing: Container(
                    width: 32.w,
                    height: 32.h,
                    decoration: BoxDecoration(
                      color: isExpanded
                          ? context.color.primary.withValues(alpha: 0.1)
                          : context.color.outline.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Icon(
                      isExpanded
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                      color: isExpanded
                          ? context.color.primary
                          : context.color.outline,
                      size: 20.sp,
                    ),
                  ),
                  initiallyExpanded: isExpanded,
                  onExpansionChanged: (expanded) {
                    if (mounted) {
                      setState(() {
                        _expandedContactIndex = expanded ? index : -1;
                      });
                    }
                  },
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  collapsedShape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  children: [
                    // Divider with gradient
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 20.w),
                      height: 1,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            context.color.outline.withValues(alpha: 0.2),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: EdgeInsets.all(16.w),
                            decoration: BoxDecoration(
                              color: context.color.surface.withValues(alpha: 0.5),
                              borderRadius: BorderRadius.circular(12.r),
                              border: Border.all(
                                color: context.color.outline.withValues(alpha: 0.1),
                                width: 1,
                              ),
                            ),
                            width: double.infinity,
                            child: Text(
                              option.description,
                              style: context.textTheme.bodyMedium?.copyWith(
                                color: context.color.tertiary,
                                height: 1.6,
                                fontSize: 14.sp,
                              ),
                            ),
                          ),
                          if (option.phoneNumber != null) ...[
                            SizedBox(height: 12.h),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                              decoration: BoxDecoration(
                                color: context.color.primary.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(8.r),
                                border: Border.all(
                                  color: context.color.primary.withValues(alpha: 0.2),
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.phone,
                                    size: 16.sp,
                                    color: context.color.primary,
                                  ),
                                  SizedBox(width: 8.w),
                                  Text(
                                    option.phoneNumber!,
                                    style: context.textTheme.bodyMedium?.copyWith(
                                      color: context.color.primary,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14.sp,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                          SizedBox(height: 16.h),
                          GestureDetector(
                            onTap: () => _handleContactAction(option),
                            child: Container(
                              width: double.infinity,
                              padding: EdgeInsets.symmetric(
                                horizontal: 20.w,
                                vertical: 12.h,
                              ),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    context.color.primary,
                                    context.color.primary.withValues(alpha: 0.8),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(12.r),
                                boxShadow: [
                                  BoxShadow(
                                    color: context.color.primary.withValues(alpha: 0.3),
                                    blurRadius: 8,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.arrow_forward,
                                    color: Colors.white,
                                    size: 18.sp,
                                  ),
                                  SizedBox(width: 8.w),
                                  Text(
                                    option.action,
                                    style: context.textTheme.bodyMedium?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14.sp,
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
            }),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }

  void _handleContactAction(ContactOption option) {
    switch (option.type) {
      case ContactType.customerService:
        _openCustomerService();
        break;
      case ContactType.whatsapp:
        _openWhatsApp(option.phoneNumber);
        break;
      case ContactType.website:
        _openWebsite();
        break;
      case ContactType.facebook:
        _openFacebook();
        break;
      case ContactType.tiktok:
        _openTiktok();
        break;
        case ContactType.instagram:
          _openInstagram();
          break;
        case ContactType.linkedin:
          _openLinkedIn();
          break;
      }
    }

  void _openCustomerService() {
    _launchEmail(
      email: AppConstants.supportEmail,
      subject: AppConstants.supportEmailSubject,
      body: AppConstants.supportEmailBody,
    );
  }

  void _openWhatsApp(String? phoneNumber) {
    if (phoneNumber != null) {
      // Remove formatting from phone number
      final cleanPhone = phoneNumber.replaceAll(RegExp(r'[^\d]'), '');
      final whatsappUrl = 'https://wa.me/$cleanPhone';
      _launchUrl(whatsappUrl);
    }
  }

  void _openWebsite() {
    _launchUrl(AppConstants.websiteUrl);
  }

  void _openFacebook() {
    _launchUrl(AppConstants.facebookUrl);
  }

  void _openTiktok() {
    _launchUrl(AppConstants.tiktokUrl);
  }

  void _openInstagram() {
    _launchUrl(AppConstants.instagramUrl);
  }

  void _openLinkedIn() {
    _launchUrl(AppConstants.linkedinUrl);
  }

  void _launchEmail({
    required String email,
    String? subject,
    String? body,
  }) async {
    try {
      final emailUri = Uri(
        scheme: 'mailto',
        path: email,
        query: _encodeQueryParameters({
          if (subject != null) 'subject': subject,
          if (body != null) 'body': body,
        }),
      );
      
      await launchUrl(emailUri, mode: LaunchMode.externalApplication);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not open email app. Please check if you have an email app installed.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  String? _encodeQueryParameters(Map<String, String> params) {
    return params.entries
        .map((MapEntry<String, String> e) =>
            '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}',)
        .join('&');
  }

  void _launchUrl(String url) async {
    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Could not open $url'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error opening link: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}
