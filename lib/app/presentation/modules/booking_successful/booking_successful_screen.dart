
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:music_near_me/app/utlis/route_ext.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/use_case/download_invoice_use_case.dart';
import 'dart:typed_data';
import 'package:share_plus/share_plus.dart';

class BookingSuccessfulScreen extends StatefulWidget {
  final String? bookingId;
  
  const BookingSuccessfulScreen({super.key, this.bookingId});

  @override
  State<BookingSuccessfulScreen> createState() => _BookingSuccessfulScreenState();
}

class _BookingSuccessfulScreenState extends State<BookingSuccessfulScreen> {
  bool _isDownloading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1E3A8A), // Lighter shade
              Color(0xFF0A2A5A), // Medium dark shade
              Color(0xFF041D3E), // Darkest shade (primary color)
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: dimen_24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Success Title
                Padding(
                  padding: EdgeInsets.only(top: dimen_24.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Spot',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 42.sp,
                          fontWeight: FontWeight.w700,
                          height: 1.2,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Secured',
                              style: TextStyle(
                                color: context.color.primary,
                                fontSize: 42.sp,
                                fontWeight: FontWeight.w700,
                                height: 1.2,
                              ),
                            ),
                            TextSpan(
                              text: '!',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 42.sp,
                                fontWeight: FontWeight.w700,
                                height: 1.2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Success Image
                Expanded(
                  child: Center(
                    child: SvgPicture.asset(
                      'assets/images/success_image.svg',
                      width: 320.w,
                      height: 320.h,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                // Confirmation Message
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: dimen_16.w,
                    vertical: dimen_20.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.2),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    children: [
                      Text(
                        '🎉 Your Perfect Parking Awaits!',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w700,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: dimen_8.h),
                      Text(
                        'Reservation confirmed! Your spot is ready and waiting. Check your booking details anytime from Home.',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.8),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),

                SizedBox(height: dimen_24.h),

                // Download Invoice Button
                Container(
                  width: double.infinity,
                  height: 56.h,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        context.color.primary,
                        context.color.primary.withValues(alpha: 0.8),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(28.r),
                    boxShadow: [
                      BoxShadow(
                        color: context.color.primary.withValues(alpha: 0.3),
                        blurRadius: 12.0,
                        offset: const Offset(0, 4),
                        spreadRadius: 0,
                      ),
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 24.0,
                        offset: const Offset(0, 8),
                        spreadRadius: 0,
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(28.r),
                      onTap: widget.bookingId != null && !_isDownloading
                          ? _downloadInvoice
                          : null,
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (_isDownloading)
                              SizedBox(
                                width: 20.w,
                                height: 20.h,
                                child: const CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                ),
                              )
                            else
                              Icon(
                                Icons.download,
                                color: Colors.white,
                                size: 24.sp,
                              ),
                            SizedBox(width: 12.w),
                            Text(
                              'Download Invoice',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: dimen_16.h),

                // Back to Home Button
                Container(
                  width: double.infinity,
                  height: 56.h,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(28.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.15),
                        blurRadius: 12.0,
                        offset: const Offset(0, 4),
                        spreadRadius: 0,
                      ),
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.08),
                        blurRadius: 24.0,
                        offset: const Offset(0, 8),
                        spreadRadius: 0,
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(28.r),
                      onTap: () {
                        context.popUpToHome();
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.home_outlined,
                              color: context.color.primary,
                              size: 24.sp,
                            ),
                            SizedBox(width: 12.w),
                            Text(
                              'Back to Home',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: dimen_32.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _downloadInvoice() async {
    if (widget.bookingId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Booking ID not available'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    try {
      setState(() {
        _isDownloading = true;
      });

      // Download invoice using the use case
      final downloadInvoiceUseCase = inject<DownloadInvoiceUseCase>();
      final pdfBytes = await downloadInvoiceUseCase.execute(widget.bookingId!);

      setState(() {
        _isDownloading = false;
      });

      // Save file to device and share
      await _saveAndSharePdf(pdfBytes);
    } catch (e) {
      setState(() {
        _isDownloading = false;
      });
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to download invoice: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _saveAndSharePdf(List<int> pdfBytes) async {
    try {
      final fileName = 'invoice_${widget.bookingId}.pdf';

      // Convert List<int> to Uint8List
      final uint8List = Uint8List.fromList(pdfBytes);

      // Create XFile from bytes
      final xFile = XFile.fromData(
        uint8List,
        name: fileName,
        mimeType: 'application/pdf',
      );

      // Share the file
      await SharePlus.instance.share(
        ShareParams(
          files: [xFile],
          text: 'Booking Invoice - ${widget.bookingId}',
        ),
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Invoice downloaded successfully!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to save invoice: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}
