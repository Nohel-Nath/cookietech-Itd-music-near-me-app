import 'package:flutter_stripe/flutter_stripe.dart';

import 'package:music_near_me/app/presentation/shared/widget/primary_button.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_app_bar.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/domain/model/setup_intent.dart' as payment;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddCardScreen extends StatefulWidget {
  final payment.SetupIntent setupIntent;

  const AddCardScreen({
    super.key,
    required this.setupIntent,
  });

  @override
  State<AddCardScreen> createState() => _AddCardScreenState();
}

class _AddCardScreenState extends State<AddCardScreen> {
  CardFieldInputDetails? _cardDetails;
  bool _isLoading = false;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Add Card',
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
                  // Instructions
                  _buildInstructions(context),
                  
                  SizedBox(height: 32.h),
                  
                  // Stripe Card Field
                  _buildStripeCardField(context),
                  
                  SizedBox(height: 32.h),
                  
                  // Security Note
                  _buildSecurityNote(context),
                ],
              ),
            ),
          ),
          
          // Add Card Button
          Padding(
            padding: EdgeInsets.all(24.w),
            child: SizedBox(
              width: double.infinity,
              child: PrimaryButton(
                text: _isLoading ? 'Adding Card...' : 'Add Card',
                onPressed: _canAddCard() ? _handleAddCard : null,
                padding: EdgeInsets.symmetric(vertical: 16.h),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInstructions(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: context.color.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: context.color.primary.withOpacity(0.2),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.info_outline,
            color: context.color.primary,
            size: 24.w,
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Secure Payment',
                  style: context.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: context.color.primary,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  'Your card details are secured by Stripe and encrypted end-to-end.',
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.color.primary.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStripeCardField(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Card Information',
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        SizedBox(height: 16.h),
        
        // Stripe Card Form Field
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: Colors.grey.shade300,
              width: 1.5,
            ),
          ),
          child: CardFormField(
            onCardChanged: (cardDetails) {
              setState(() {
                _cardDetails = cardDetails;
              });
            },
            enablePostalCode: false,
            style: CardFormStyle(
              backgroundColor: Colors.white,
              borderColor: Colors.transparent,
              borderWidth: 0,
              borderRadius: 12,
              cursorColor: context.color.primary,
              fontSize: 16,
              placeholderColor: Colors.grey.shade500,
              textColor: Colors.black,
            ),
          ),
        ),
        
        SizedBox(height: 12.h),
        
        // Card validation status
        if (_cardDetails != null) ...[
          Row(
            children: [
              Icon(
                _cardDetails!.complete 
                    ? Icons.check_circle 
                    : Icons.info_outline,
                size: 16.w,
                color: _cardDetails!.complete 
                    ? Colors.green 
                    : Colors.orange,
              ),
              SizedBox(width: 8.w),
              Text(
                _cardDetails!.complete 
                    ? 'Card details are valid' 
                    : 'Please complete card information',
                style: context.textTheme.bodySmall?.copyWith(
                  color: _cardDetails!.complete 
                      ? Colors.green 
                      : Colors.orange,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildSecurityNote(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: Colors.grey.shade200,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.security,
            color: Colors.grey.shade600,
            size: 20.w,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your payment information is secure',
                  style: context.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: Colors.grey.shade700,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  'We use industry-standard encryption to protect your card details.',
                  style: context.textTheme.bodySmall?.copyWith(
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Check if card can be added
  bool _canAddCard() {
    return _cardDetails?.complete == true && !_isLoading;
  }

  // Handle add card action
  Future<void> _handleAddCard() async {
    if (!_canAddCard()) return;

    final scaffoldMessenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    setState(() => _isLoading = true);

    // Confirm setup intent with Stripe
    final paymentIntent = await Stripe.instance.confirmSetupIntent(
      paymentIntentClientSecret: widget.setupIntent.clientSecret,
      params: const PaymentMethodParams.card(
        paymentMethodData: PaymentMethodData(),
      ),
    );




    // try
    // {
    //
    //
    //
    //   if (paymentIntent.status == PaymentIntentsStatus.Succeeded) {
    //     // Success - card was added
    //     scaffoldMessenger.showSnackBar(
    //       SnackBar(
    //         content: Row(
    //           children: [
    //             Icon(Icons.check_circle, color: Colors.white),
    //             SizedBox(width: 8.w),
    //             Text('Card added successfully!'),
    //           ],
    //         ),
    //         backgroundColor: Colors.green,
    //         behavior: SnackBarBehavior.floating,
    //       ),
    //     );
    //
    //     // Navigate back with success result
    //     navigator.pop(true);
    //   } else {
    //     // Setup intent was not successful
    //     throw Exception('Setup intent was not completed successfully');
    //   }
    // } on StripeException catch (e) {
    //   // Handle Stripe-specific errors
    //   final String errorMessage = e.error.message ?? 'Something wrong';
    //
    //   // switch (e.error.code) {
    //   //   case FailureCode.Canceled:
    //   //     errorMessage = 'Your card was declined. Please try a different card.';
    //   //     break;
    //   //   case FailureCode.Timeout:
    //   //     errorMessage = 'Your card has expired. Please try a different card.';
    //   //     break;
    //   //   case FailureCode.Failed:
    //   //     errorMessage = 'Your card\'s security code is incorrect.';
    //   //     break;
    //   //   case FailureCode.Unknown:
    //   //     errorMessage = 'An error occurred while processing your card.';
    //   //     break;
    //   //   }
    //
    //   scaffoldMessenger.showSnackBar(
    //     SnackBar(
    //       content: Row(
    //         children: [
    //           Icon(Icons.error_outline, color: Colors.white),
    //           SizedBox(width: 8.w),
    //           Expanded(child: Text(errorMessage)),
    //         ],
    //       ),
    //       backgroundColor: Colors.red,
    //       behavior: SnackBarBehavior.floating,
    //       duration: Duration(seconds: 4),
    //     ),
    //   );
    // } catch (e) {
    //   // Handle other errors
    //   scaffoldMessenger.showSnackBar(
    //     SnackBar(
    //       content: Row(
    //         children: [
    //           Icon(Icons.error_outline, color: Colors.white),
    //           SizedBox(width: 8.w),
    //           Expanded(child: Text('An unexpected error occurred: ${e.toString()}')),
    //         ],
    //       ),
    //       backgroundColor: Colors.red,
    //       behavior: SnackBarBehavior.floating,
    //       duration: Duration(seconds: 4),
    //     ),
    //   );
    // } finally {
    //   if (mounted) {
    //     setState(() => _isLoading = false);
    //   }
    // }
  }

  // Show error and navigate back
  void _showErrorAndGoBack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
      ),
    );
    Navigator.of(context).pop();
  }
}
