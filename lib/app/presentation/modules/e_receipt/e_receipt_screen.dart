  
import 'package:music_near_me/app/presentation/shared/widget/primary_button.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_app_bar.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EReceiptScreen extends StatelessWidget {
  const EReceiptScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'E-Receipt',
        centerTitle: true,
        backgroundColor: Colors.white,
        onBack: () => Navigator.of(context).pop(),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Barcode Section
            _buildBarcodeSection(context),
            
            SizedBox(height: 32.h),
            
            // Receipt Details Section
            _buildReceiptDetailsSection(context),
            
            SizedBox(height: 32.h),
            
            // Cost Summary Section
            _buildCostSummarySection(context),
            
            SizedBox(height: 32.h),
            
            // Payment and Transaction Details Section
            _buildPaymentDetailsSection(context),
            
            SizedBox(height: 48.h),
            
            // Download Button
            _buildDownloadButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildBarcodeSection(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 120.h,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Center(
        child: _buildBarcode(),
      ),
    );
  }

  Widget _buildBarcode() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        50, // Number of barcode lines
        (index) => Container(
          width: 2.w,
          height: 80.h,
          margin: EdgeInsets.symmetric(horizontal: 0.5.w),
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(1.r),
          ),
        ),
      ),
    );
  }

  Widget _buildReceiptDetailsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDetailRow(context, 'Car', 'Toyota Fortuner (SUV)'),
        SizedBox(height: 16.h),
        _buildDetailRow(context, 'Car Number Plate', 'GR 456-EFGH'),
        SizedBox(height: 16.h),
        _buildDetailRow(context, 'Parking', 'SecurePark Hub'),
        
        SizedBox(height: 24.h),
        
        // Divider
        Divider(height: 1.h, color: Colors.grey.shade300),
        
        SizedBox(height: 24.h),
        
        _buildDetailRow(context, 'Arriving Time', 'October 04 | 07:00 AM'),
        SizedBox(height: 16.h),
        _buildDetailRow(context, 'Exit Time', 'October 04 | 08:00 AM'),
        SizedBox(height: 16.h),
        _buildDetailRow(context, 'Slot', 'A06 (1st Floor)'),
      ],
    );
  }

  Widget _buildCostSummarySection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDetailRow(context, 'Amount', '\$5.00 /hr'),
        SizedBox(height: 16.h),
        _buildDetailRow(context, 'Total Hours', '01:00'),
        SizedBox(height: 16.h),
        _buildDetailRow(context, 'Fees', '\$2.00'),
        
        SizedBox(height: 24.h),
        
        // Dotted divider
        Row(
          children: List.generate(
            40, // Number of dots
            (index) => Expanded(
              child: Container(
                height: 1.h,
                margin: EdgeInsets.symmetric(horizontal: 1.w),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(0.5.r),
                ),
              ),
            ),
          ),
        ),
        
        SizedBox(height: 24.h),
        
        _buildDetailRow(
          context, 
          'Total', 
          '\$7.00',
          isTotal: true,
        ),
      ],
    );
  }

  Widget _buildPaymentDetailsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDetailRow(context, 'Payment Methods', 'Paypal'),
        SizedBox(height: 16.h),
        _buildDetailRow(context, 'Date', '23 Aug 2023, 04:25 PM'),
        SizedBox(height: 16.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Transaction ID',
              style: context.textTheme.bodyMedium?.copyWith(
                color: Colors.grey.shade600,
              ),
            ),
            Row(
              children: [
                Text(
                  'TR2565HGJD',
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(width: 8.w),
                GestureDetector(
                  onTap: () {
                    // Handle copy to clipboard
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('Transaction ID copied to clipboard'),
                        backgroundColor: context.color.primary,
                      ),
                    );
                  },
                  child: Icon(
                    Icons.copy,
                    size: 16.w,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDownloadButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: PrimaryButton(
        text: 'Download E-Receipt',
        onPressed: () {
          // Handle download e-receipt
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('Downloading E-Receipt...'),
              backgroundColor: context.color.primary,
            ),
          );
        },
        padding: EdgeInsets.symmetric(vertical: 16.h),
      ),
    );
  }

  Widget _buildDetailRow(BuildContext context, String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: context.textTheme.bodyMedium?.copyWith(
            color: isTotal ? Colors.black : Colors.grey.shade600,
            fontWeight: isTotal ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
        Text(
          value,
          style: context.textTheme.bodyMedium?.copyWith(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
