import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:music_near_me/app/domain/model/payment_method.dart'
    as ps_payment;
import 'package:music_near_me/app/presentation/modules/payment_method/view_model/payment_method_view_model.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';

class PaymentMethodCard extends StatelessWidget {
  final ps_payment.PaymentMethod paymentMethod;
  final PaymentMethodViewModel viewModel;
  final bool isSelected;
  final VoidCallback onTap;

  const PaymentMethodCard({
    super.key,
    required this.paymentMethod,
    required this.viewModel,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      child: GestureDetector(
        onTap: onTap,
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Calculate card height based on screen width with proper aspect ratio
            final cardWidth = constraints.maxWidth;
            final cardHeight = (cardWidth * 0.6).clamp(
              140.h,
              200.h,
            ); // Credit card aspect ratio ~1.6:1

            return Container(
              height: cardHeight,
              decoration: BoxDecoration(
                gradient: _getCardGradient(paymentMethod.brand),
                borderRadius: BorderRadius.circular(20.r),
                boxShadow: isSelected
                    ? [
                        // Selection shadow - primary color glow
                        BoxShadow(
                          color: context.color.primary.withValues(alpha: 0.4),
                          blurRadius: 25,
                          offset: const Offset(0, 8),
                          spreadRadius: 2,
                        ),
                        BoxShadow(
                          color: context.color.primary.withValues(alpha: 0.2),
                          blurRadius: 50,
                          offset: const Offset(0, 16),
                          spreadRadius: 4,
                        ),
                        // Inner glow effect
                        BoxShadow(
                          color: Colors.white.withValues(alpha: 0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                          spreadRadius: 0,
                        ),
                      ]
                    : [
                        // Default shadow
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.15),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                          spreadRadius: 0,
                        ),
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.08),
                          blurRadius: 40,
                          offset: const Offset(0, 16),
                          spreadRadius: 0,
                        ),
                      ],
              ),
              child: Stack(
                children: [
                  // SVG Card background
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20.r),
                      child: SvgPicture.asset(
                        'assets/images/card_background.svg',
                        fit: BoxFit.cover,
                        colorFilter: ColorFilter.mode(
                          Colors.white.withValues(alpha: 0.1),
                          BlendMode.modulate,
                        ),
                      ),
                    ),
                  ),

                  // Card content with flexible layout
                  Padding(
                    padding: EdgeInsets.all(cardHeight * 0.12),
                    // Responsive padding
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Top row with app name, brand logo and selection
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Left side - App name and chip/contactless
                            Flexible(
                              flex: 2,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // App name logo
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: SizedBox(
                                      height: (cardHeight * 0.12).clamp(
                                        16.h,
                                        20.h,
                                      ),
                                      child: SvgPicture.asset(
                                        'assets/images/app_name.svg',
                                        colorFilter: ColorFilter.mode(
                                          Colors.white.withValues(alpha: 0.9),
                                          BlendMode.srcIn,
                                        ),
                                        fit: BoxFit.fitHeight,
                                        alignment: Alignment.centerLeft,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 8.h),
                                  // Chip and contactless row
                                  Image.asset(
                                    'assets/images/nfc_image.png',
                                    fit: BoxFit.cover,
                                  ),
                                ],
                              ),
                            ),
                            // Right side - Brand logo and selection
                            Flexible(
                              flex: 1,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Flexible(
                                    child: Text(
                                      paymentMethod.brand.toUpperCase(),
                                      style: context.textTheme.titleMedium
                                          ?.copyWith(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w700,
                                            fontSize: (cardHeight * 0.1).clamp(
                                              14.sp,
                                              18.sp,
                                            ),
                                            letterSpacing: 1.2,
                                          ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  SizedBox(width: 8.w),
                                  _buildCardRadioButton(context, isSelected),
                                ],
                              ),
                            ),
                          ],
                        ),

                        // Card number (left aligned)
                        Text(
                          paymentMethod.maskedCardNumber,
                          style: context.textTheme.headlineSmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 2.0,
                            fontSize: (cardHeight * 0.11).clamp(16.sp, 20.sp),
                          ),
                        ),

                        // Bottom row with name and expiry + default badge
                        Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Name',
                                        style: context.textTheme.bodySmall
                                            ?.copyWith(
                                              color: Colors.white.withValues(
                                                alpha: 0.7,
                                              ),
                                              fontSize: (cardHeight * 0.06)
                                                  .clamp(9.sp, 11.sp),
                                              letterSpacing: 0.5,
                                            ),
                                      ),
                                      SizedBox(height: 2.h),
                                      Text(
                                        viewModel.cardHolderName,
                                        style: context.textTheme.bodyMedium
                                            ?.copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w500,
                                              fontSize: (cardHeight * 0.08)
                                                  .clamp(12.sp, 14.sp),
                                            ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                                Flexible(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        'Expired Date',
                                        style: context.textTheme.bodySmall
                                            ?.copyWith(
                                              color: Colors.white.withValues(
                                                alpha: 0.7,
                                              ),
                                              fontSize: (cardHeight * 0.06)
                                                  .clamp(9.sp, 11.sp),
                                              letterSpacing: 0.5,
                                            ),
                                      ),
                                      SizedBox(height: 2.h),
                                      Text(
                                        '**/**',
                                        style: context.textTheme.bodyMedium
                                            ?.copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w500,
                                              fontSize: (cardHeight * 0.08)
                                                  .clamp(12.sp, 14.sp),
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  LinearGradient _getCardGradient(String brand) {
    switch (brand.toLowerCase()) {
      case 'visa':
        return const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1434A4), Color(0xFF1565C0)],
        );
      case 'mastercard':
        return const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFF5722), Color(0xFFE64A19)],
        );
      case 'amex':
      case 'american express':
        return const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2E7D32), Color(0xFF388E3C)],
        );
      case 'discover':
        return const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFF6F00), Color(0xFFFF8F00)],
        );
      default:
        return const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF424242), Color(0xFF616161)],
        );
    }
  }

  Widget _buildCardRadioButton(BuildContext context, bool isSelected) {
    return Container(
      width: 20.w,
      height: 20.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        border: Border.all(
          color: isSelected
              ? Colors.white
              : Colors.white.withValues(alpha: 0.7),
          width: 2,
        ),
      ),
      child: isSelected
          ? Container(
              margin: EdgeInsets.all(2.w),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.green.shade600,
              ),
              child: Icon(Icons.check, size: 12.w, color: Colors.white),
            )
          : null,
    );
  }
}
