  
import 'package:music_near_me/app/presentation/shared/widget/primary_button.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_app_bar.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ETicketScreen extends StatelessWidget {
  const ETicketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'E-Ticket',
        centerTitle: true,
        backgroundColor: Colors.white,
        onBack: () => Navigator.of(context).pop(),
      ),
      body: Container(
        color: Colors.grey.shade200,
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // E-Ticket Card with Side Perforations
                    ClipPath(
                      clipper: TicketPerforationClipper(),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16.r),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: IntrinsicHeight(
                          child: Column(
                            children: [
                              // QR Code Section
                              Expanded(child: _buildQRCodeSection(context),),

                              // Dotted line in center where cuts are
                              _buildCenterPerforationLine(context),

                              // Booking Details Section
                              Expanded(child: _buildBookingDetailsSection(context),)

                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // Navigate to Parking Slot Button
            SizedBox(
              width: double.infinity,
              child: PrimaryButton(
                text: 'Navigate to Parking Slot',
                onPressed: () {
                  // Handle navigation to parking slot
                  _navigateToParkingSlot(context);
                },
                padding: EdgeInsets.symmetric(vertical: 16.h),
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }

  Widget _buildQRCodeSection(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(32.w),
      child: Column(
        children: [
          // QR Code Image
          Container(
            width: 200.w,
            height: 200.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: Image.network(
                'https://support.thinkific.com/hc/article_attachments/360042081334/5d37325ea1ff6.png',
                width: 200.w,
                height: 200.w,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    width: 200.w,
                    height: 200.w,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Center(
                      child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded / 
                              loadingProgress.expectedTotalBytes!
                            : null,
                      ),
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 200.w,
                    height: 200.w,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.qr_code,
                        color: Colors.white,
                        size: 120.w,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCenterPerforationLine(BuildContext context) {
    return Container(
      height: 1.h,
      width: double.infinity,
      child: Row(
        children: List.generate(
          40, // More dashes to fill the width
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
    );
  }

  Widget _buildBookingDetailsSection(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(24.w),
      child: Column(
        children: [
          // Left and Right Column Details
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left Column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDetailRow(context, 'Name', 'Esther Howard'),
                    SizedBox(height: 16.h),
                    _buildDetailRow(context, 'Parking', 'SecurePark H...'),
                    SizedBox(height: 16.h),
                    _buildDetailRow(context, 'Arrive Time', '07:00 AM'),
                    SizedBox(height: 16.h),
                    _buildDetailRow(context, 'Date', '04 Oct'),
                  ],
                ),
              ),
              
              SizedBox(width: 32.w),
              
              // Right Column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDetailRow(context, 'Vehicle Number Plate', 'GR 456-EFGH'),
                    SizedBox(height: 16.h),
                    _buildDetailRow(context, 'Parking Slot', 'A06 (1st Floor)'),
                    SizedBox(height: 16.h),
                    _buildDetailRow(context, 'Exit Time', '08:00 AM'),
                    SizedBox(height: 16.h),
                    _buildDetailRow(context, 'Total Payment', '\$7.00'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(BuildContext context, String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: context.textTheme.bodySmall?.copyWith(
            color: Colors.grey.shade600,
            fontWeight: FontWeight.w400,
          ),
        ),
        SizedBox(height: 4.h),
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

  void _navigateToParkingSlot(BuildContext context) {
    // TODO: Implement navigation to parking slot functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Navigating to Parking Slot...'),
        backgroundColor: context.color.primary,
      ),
    );
  }
}

// Custom Clipper for Ticket Side Perforations
class TicketPerforationClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    
    // Start from top-left
    path.moveTo(16, 0);
    
    // Top edge
    path.lineTo(size.width - 16, 0);
    
    // Top-right corner
    path.quadraticBezierTo(size.width, 0, size.width, 16);
    
    // Right edge with perforation cut
    path.lineTo(size.width, size.height / 2 - 10);
    
    // Right side perforation cut (semi-circle)
    path.arcToPoint(
      Offset(size.width, size.height / 2 + 10),
      radius: const Radius.circular(10),
      clockwise: false,
    );
    
    // Continue right edge
    path.lineTo(size.width, size.height - 16);
    
    // Bottom-right corner
    path.quadraticBezierTo(size.width, size.height, size.width - 16, size.height);
    
    // Bottom edge
    path.lineTo(16, size.height);
    
    // Bottom-left corner
    path.quadraticBezierTo(0, size.height, 0, size.height - 16);
    
    // Left edge with perforation cut
    path.lineTo(0, size.height / 2 + 10);
    
    // Left side perforation cut (semi-circle)
    path.arcToPoint(
      Offset(0, size.height / 2 - 10),
      radius: const Radius.circular(10),
      clockwise: false,
    );
    
    // Continue left edge
    path.lineTo(0, 16);
    
    // Top-left corner
    path.quadraticBezierTo(0, 0, 16, 0);
    
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}


