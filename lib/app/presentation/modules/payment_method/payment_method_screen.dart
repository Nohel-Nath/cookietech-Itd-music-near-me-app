import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:flutter_svg/svg.dart';

import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/domain/model/booking_data.dart';
import 'package:music_near_me/app/domain/model/payment_method.dart'
    as ps_payment;
import 'package:music_near_me/app/presentation/modules/payment_method/view_model/payment_method_view_model.dart';
import 'package:music_near_me/app/presentation/modules/payment_method/widget/payment_method_card.dart';
import 'package:music_near_me/app/presentation/shared/widget/primary_button.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_app_bar.dart';
import 'package:music_near_me/app/routes/app_routes.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class PaymentMethodScreen extends StatefulWidget {
  final void Function(ps_payment.PaymentMethod)? onPaymentMethodSelected;
  final BookingData? bookingData;
  final Map<String, dynamic>? extra;

  const PaymentMethodScreen({
    super.key,
    this.onPaymentMethodSelected,
    this.bookingData,
    this.extra,
  });

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends ScreenState<PaymentMethodScreen> {
  late final viewModel = factoryViewModel(() => PaymentMethodViewModel());

  bool get _isFromSettings =>
      widget.extra != null && widget.extra!['fromSettings'] == true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Payment Methods',
        centerTitle: true,
        backgroundColor: Colors.white,
        onBack: () => Navigator.of(context).pop(),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Credit & Debit Card Section
                  _buildSectionTitle(context, 'Add New Card'),
                  SizedBox(height: 16.h),
                  _buildAddCardOption(context),

                  // Saved Payment Methods
                  StateBuilder(
                    state: viewModel.loadPaymentMethodsCommand,
                    builder: (context, paymentMethods, _) {
                      if (viewModel.isLoading) {
                        return _buildLoadingState();
                      }

                      if (viewModel.error != null) {
                        return _buildErrorState(viewModel.error!);
                      }

                      if (paymentMethods != null && paymentMethods.isNotEmpty) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 24.h),
                            _buildSectionTitle(context, 'Saved Cards'),
                            SizedBox(height: 16.h),
                            ...paymentMethods.map(
                              (paymentMethod) => StateBuilder(
                                state: viewModel.selectedPaymentMethod,
                                builder: (context, selectedMethod, _) {
                                  final isSelected =
                                      selectedMethod?.id == paymentMethod.id;
                                  return PaymentMethodCard(
                                    paymentMethod: paymentMethod,
                                    viewModel: viewModel,
                                    isSelected: isSelected,
                                    onTap: () => viewModel.selectPaymentMethod(
                                      paymentMethod,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        );
                      }

                      return const SizedBox.shrink();
                    },
                  ),
                ],
              ),
            ),
          ),

          // Button Section - Show different buttons based on navigation source
          Padding(
            padding: EdgeInsets.all(24.w),
            child: SizedBox(
              width: double.infinity,
              child: StateBuilder(
                state: viewModel.selectedPaymentMethod,
                builder: (context, selectedMethod, _) {
                  return _isFromSettings
                      ? PrimaryButton(
                          text: 'Set Default',
                          onPressed: selectedMethod != null
                              ? () {
                                  _setDefaultPaymentMethod(context);
                                }
                              : null,
                          padding: EdgeInsets.symmetric(vertical: 16.h),
                        )
                      : PrimaryButton(
                          text: 'Confirm Payment',
                          onPressed: selectedMethod != null
                              ? () {
                                  widget.onPaymentMethodSelected?.call(
                                    selectedMethod,
                                  );
                                  if (widget.bookingData != null) {
                                    context.pushNamed(
                                      AppRoutes.bookingSummary.name,
                                      extra: widget.bookingData?.copyWith(
                                        paymentMethod: viewModel
                                            .selectedPaymentMethod
                                            .value,
                                      ),
                                    );
                                  }
                                }
                              : null,
                          padding: EdgeInsets.symmetric(vertical: 16.h),
                        );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: context.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
        color: Colors.black,
      ),
    );
  }

  Widget _buildLoadingState() {
    return Container(
      margin: EdgeInsets.only(top: 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionTitle(context, 'Saved Cards'),
          SizedBox(height: 16.h),
          _buildShimmerCard(),
          SizedBox(height: 12.h),
          _buildShimmerCard(),
        ],
      ),
    );
  }

  Widget _buildErrorState(String error) {
    return Container(
      margin: EdgeInsets.only(top: 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionTitle(context, 'Saved Cards'),
          SizedBox(height: 16.h),
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: Colors.red.shade200),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.error_outline,
                  color: Colors.red.shade600,
                  size: 20.w,
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    'Failed to load payment methods',
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: Colors.red.shade700,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => viewModel.refreshPaymentMethods(),
                  child: Text(
                    'Retry',
                    style: TextStyle(color: Colors.red.shade600),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShimmerCard() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(8.r),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 16.h,
                  width: 120.w,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
                SizedBox(height: 8.h),
                Container(
                  height: 14.h,
                  width: 100.w,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 24.w,
            height: 24.w,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSavedPaymentMethod(
    BuildContext context,
    ps_payment.PaymentMethod paymentMethod,
  ) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      child: StateBuilder(
        state: viewModel.selectedPaymentMethod,
        builder: (context, selectedMethod, _) {
          final isSelected = selectedMethod?.id == paymentMethod.id;

          return GestureDetector(
            onTap: () {
              viewModel.selectPaymentMethod(paymentMethod);
            },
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
                              color: context.color.primary.withValues(
                                alpha: 0.4,
                              ),
                              blurRadius: 25,
                              offset: const Offset(0, 8),
                              spreadRadius: 2,
                            ),
                            BoxShadow(
                              color: context.color.primary.withValues(
                                alpha: 0.2,
                              ),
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
                        padding: EdgeInsets.all(
                          cardHeight * 0.12,
                        ), // Responsive padding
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                                              Colors.white.withValues(
                                                alpha: 0.9,
                                              ),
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
                                                fontSize: (cardHeight * 0.1)
                                                    .clamp(14.sp, 18.sp),
                                                letterSpacing: 1.2,
                                              ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      SizedBox(width: 8.w),
                                      _buildCardRadioButton(isSelected),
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
                                fontSize: (cardHeight * 0.11).clamp(
                                  16.sp,
                                  20.sp,
                                ),
                              ),
                            ),

                            // Bottom row with name and expiry + default badge
                            Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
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
                                                  color: Colors.white
                                                      .withValues(alpha: 0.7),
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
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          Text(
                                            'Expired Date',
                                            style: context.textTheme.bodySmall
                                                ?.copyWith(
                                                  color: Colors.white
                                                      .withValues(alpha: 0.7),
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
          );
        },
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

  Widget _buildCardRadioButton(bool isSelected) {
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

  Widget _buildAddCardOption(BuildContext context) {
    return StateBuilder(
      state: viewModel.createSetupIntentCommand,
      builder: (context, setupIntent, _) {
        final isLoading = viewModel.isSetupIntentLoading;

        return GestureDetector(
          onTap: isLoading
              ? null
              : () async {
                  await _handleAddCardTap(context);
                },
          child: Container(
            padding: EdgeInsets.all(20.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: context.color.primary.withValues(alpha: 0.2),
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: context.color.primary.withValues(alpha: 0.08),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 48.w,
                  height: 48.h,
                  decoration: BoxDecoration(
                    color: context.color.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(
                    Icons.add_card,
                    color: context.color.primary,
                    size: 24.sp,
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Add New Card',
                        style: context.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: context.color.onSurface,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        'Credit or debit card',
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: context.color.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                if (isLoading)
                  SizedBox(
                    width: 20.w,
                    height: 20.w,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        context.color.primary,
                      ),
                    ),
                  )
                else
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 18.sp,
                    color: context.color.onSurfaceVariant,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _handleAddCardTap(BuildContext context) async {
    // Store context references before async operation
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    try {
      // Create setup intent for adding a new card
      final value = await viewModel.createSetupIntentCommand.execute();

      value?.when(
        onSuccess: (value) async {
          await Stripe.instance.initPaymentSheet(
            paymentSheetParameters: SetupPaymentSheetParameters(
              setupIntentClientSecret: value.clientSecret,
              merchantDisplayName: 'ParkSight',
              primaryButtonLabel: 'Save card',
              customerId: '1234',
              style: ThemeMode.system,
            ),
          );

          // Step 3: Present payment sheet
          await Stripe.instance.presentPaymentSheet();

          // Step 4: Retrieve the setup intent to get payment method ID
          final retrievedIntent = await Stripe.instance.retrieveSetupIntent(
            value.clientSecret,
          );

          // Step 5: Confirm setup intent with backend API
          await viewModel.confirmSetupIntent(
            setupIntentId: retrievedIntent.id,
            paymentMethodId: retrievedIntent.paymentMethodId,
            purpose: 'payment',
          );

          // Check if confirmation was successful
          if (viewModel.isConfirmSetupSuccess) {
            scaffoldMessenger.showSnackBar(
              const SnackBar(
                content: Text('Payment method added successfully!'),
                backgroundColor: Colors.green,
              ),
            );
          } else if (viewModel.confirmSetupError != null) {
            scaffoldMessenger.showSnackBar(
              SnackBar(
                content: Text(
                  'Failed to save payment method: ${viewModel.confirmSetupError}',
                ),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
      );
    } catch (e) {
      // Handle any unexpected errors
      if (!mounted) return;

      scaffoldMessenger.showSnackBar(
        SnackBar(
          content: Text('An error occurred: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _setDefaultPaymentMethod(BuildContext context) {
    final selectedMethod = viewModel.selectedPaymentMethodObject;
    if (selectedMethod != null) {
      // TODO: Implement API call to set default payment method
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${selectedMethod.displayName} set as default'),
          backgroundColor: context.color.primary,
        ),
      );

      // Navigate back to settings after setting default
      Navigator.of(context).pop();
    }
  }
}
