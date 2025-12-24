
import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/booking.dart';
import 'package:music_near_me/app/domain/model/vehicle.dart';
import 'package:music_near_me/app/domain/model/vehicle_type.dart';
import 'package:music_near_me/app/domain/use_case/download_invoice_use_case.dart';
import 'package:music_near_me/app/presentation/modules/booking_details/view_model/booking_details_view_model.dart';
import 'package:music_near_me/app/presentation/modules/messaging/messaging_navigation_helper.dart';
import 'package:music_near_me/app/presentation/modules/parking_details/widget/parking_basic_info.dart';
import 'package:music_near_me/app/presentation/modules/vehicles/widgets/vehicles_list_item.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_app_bar.dart';
import 'package:music_near_me/app/presentation/shared/widget/host_profile_section.dart';
import 'package:music_near_me/app/presentation/modules/shared/widget/booking_reviews_section.dart';
import 'package:music_near_me/app/presentation/modules/rating_reviews/give_review_bottom_sheet.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:typed_data';
import 'package:share_plus/share_plus.dart';

class BookingDetailsScreen extends StatefulWidget {
  final String bookingId;

  const BookingDetailsScreen({super.key, required this.bookingId});

  @override
  State<BookingDetailsScreen> createState() => _BookingDetailsScreenState();
}

class _BookingDetailsScreenState extends ScreenState<BookingDetailsScreen> {
  late final BookingDetailsViewModel _viewModel = factoryViewModel(
    () => BookingDetailsViewModel(bookingId: widget.bookingId),
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadBookingDetails();
    });
  }

  void _loadBookingDetails() {
    _viewModel.getBookingDetailsCommand.execute(
      onLoading: (isLoading) {
        if (isLoading) {
          showLoading(lottieAsset: AppAssets.jsonParkSightLoader);
        } else {
          hideLoading();
        }
      },
      onSuccess: (booking) {
        hideLoading();

        _handleBookingSuccess(booking);
      },
      onError: (error) {
        hideLoading();
        onError(error);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.surface,
      appBar: CustomAppBar(
        title: 'Booking Details',
        centerTitle: true,
        backgroundColor: context.color.surface,
      ),
      body: StateBuilder(
        state: _viewModel.getBookingDetailsCommand,
        builder: (context, booking, child) {
          // Check if command is loading

          // If booking is still null after loading is complete, show not found
          if (booking == null) {
            return _buildNotFoundState(context);
          }

          // Use the booking from the command state (now guaranteed to be non-null)
          final currentBooking = booking;

          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 8.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Status Header Card
                      _buildStatusHeaderCard(context, currentBooking),
                      SizedBox(height: 16.h),

                      // Parking Information Section (from ViewModel)
                      StateBuilder(
                        state: _viewModel.getListingDetailsCommand,
                        builder: (context, listing, _) {
                          if (listing != null) {
                            return Column(
                              children: [
                                _buildSectionCard(
                                  context,
                                  child: ParkingBasicInfo(
                                    listing: listing,
                                    showSendButton: false,
                                    showPadding: false,
                                  ),
                                ),
                                SizedBox(height: 16.h),
                              ],
                            );
                          }
                          return const SizedBox.shrink();
                        },
                      ),

                      // Vehicle Information Section
                      _buildVehicleCard(context, currentBooking),
                      SizedBox(height: 16.h),

                      // Booking Information Section
                      _buildSectionCard(
                        context,
                        title: 'Booking Details',
                        child: _buildBookingDetailsContent(
                          context,
                          currentBooking,
                        ),
                      ),
                      SizedBox(height: 16.h),

                      // Payment Details Section
                      _buildSectionCard(
                        context,
                        title: 'Payment Details',
                        child: _buildPaymentDetailsContent(
                          context,
                          currentBooking,
                        ),
                      ),
                      SizedBox(height: 16.h),

                      // Host Profile Section
                      StateBuilder(
                        state: _viewModel.getHostProfileCommand,
                        builder: (context, hostProfile, _) {
                          return HostProfileSection(
                            hostProfile: hostProfile,
                            isLoading:
                                _viewModel.getHostProfileCommand.isLoading,
                            hasError:
                                _viewModel.getHostProfileCommand.error != null,
                            onMessageTap:
                                () => _navigateToMessage(currentBooking),
                            showMessageButton:
                                currentBooking.status ==
                                BookingStatus.confirmed,
                          );
                        },
                      ),
                      SizedBox(height: 16.h),

                      // Timeline Section
                      _buildSectionCard(
                        context,
                        title: 'Booking Timeline',
                        child: _buildTimelineContent(context, currentBooking),
                      ),

                      // Reviews Section - only show for completed bookings
                      if (currentBooking.status == BookingStatus.completed) ...[
                        SizedBox(height: 16.h),
                        StateBuilder(
                          state: _viewModel.getBookingReviewsCommand,
                          builder: (context, bookingReviews, _) {
                            return _buildSectionCard(
                              context,
                              title: 'Host Reviews',
                              child: BookingReviewsSection(
                                bookingReviews: bookingReviews,
                                isLoading:
                                    _viewModel
                                        .getBookingReviewsCommand
                                        .isLoading,
                                title: '',
                              ),
                            );
                          },
                        ),
                      ],
                      SizedBox(height: 100.h), // Space for bottom button
                    ],
                  ),
                ),
              ),

              // Download Invoice Button at bottom
              _buildDownloadInvoiceButton(context, currentBooking),
            ],
          );
        },
      ),
    );
  }

  Widget _buildNotFoundState(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120.w,
              height: 120.h,
              decoration: BoxDecoration(
                color: context.color.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.search_off,
                size: 48.sp,
                color: context.color.primary,
              ),
            ),
            SizedBox(height: 24.h),
            Text(
              'Booking not found',
              style: context.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: context.color.onSurface,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              'The booking you are looking for does not exist or has been removed.',
              textAlign: TextAlign.center,
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.color.onSurfaceVariant,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusHeaderCard(BuildContext context, Booking booking) {
    final statusColor = _getStatusColor(booking.status);
    final statusIcon = _getStatusIcon(booking.status);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: statusColor.withValues(alpha: 0.2),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: statusColor.withValues(alpha: 0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48.w,
            height: 48.h,
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(statusIcon, color: statusColor, size: 24.sp),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Booking Status',
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.color.onSurfaceVariant,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  _formatBookingStatus(booking.status),
                  style: context.textTheme.titleLarge?.copyWith(
                    color: statusColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(
                color: statusColor.withValues(alpha: 0.3),
                width: 1,
              ),
            ),
            child: Text(
              '\$${booking.totalAmount.toStringAsFixed(2)}',
              style: context.textTheme.titleMedium?.copyWith(
                color: statusColor,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard(
    BuildContext context, {
    required Widget child,
    String? title,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: context.color.outline.withValues(alpha: 0.1),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 0),
              child: Text(
                title,
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: context.color.onSurface,
                ),
              ),
            ),
            SizedBox(height: 16.h),
          ],
          Padding(
            padding: EdgeInsets.fromLTRB(
              20.w,
              title != null ? 0 : 20.h,
              20.w,
              20.h,
            ),
            child: child,
          ),
        ],
      ),
    );
  }

  Widget _buildBookingDetailsContent(BuildContext context, Booking booking) {
    return Column(
      children: [
        _buildDetailRow(
          context,
          'Arriving Time',
          _formatDateTime(booking.startDateTime),
          icon: Icons.login,
        ),
        SizedBox(height: 16.h),
        _buildDetailRow(
          context,
          'Exit Time',
          _formatDateTime(booking.endDateTime),
          icon: Icons.logout,
        ),
        SizedBox(height: 16.h),
        _buildDetailRow(
          context,
          'Duration',
          booking.formattedDuration,
          icon: Icons.schedule,
        ),
        SizedBox(height: 16.h),
        _buildDetailRow(
          context,
          'Booking Type',
          _formatBookingType(booking.bookingType),
          icon: Icons.category,
        ),
      ],
    );
  }

  Widget _buildVehicleCard(BuildContext context, Booking booking) {
    // Create a Vehicle object from booking data
    final vehicle = Vehicle(
      id: booking.vehicleId,
      model: booking.vehicleModel,
      color: booking.vehicleColor,
      licensePlate: booking.vehicleLicensePlate,
      brand: booking.vehicleBrand,
      year: '2023',
      // Default year since it's not in booking
      userId: booking.renterId,
      vehicleTypeId: '1',
      // Default vehicle type ID
      createdAt: DateTime.now(),
      updatedAt: null,
      vehicleType: const VehicleType(
        id: '1',
        name: 'Car',
        category: VehicleCategory.passenger,
      ),
    );

    return VehiclesListItem(
      vehicle: vehicle,
      onTap: () {}, // No action needed for display
    );
  }

  Widget _buildPaymentDetailsContent(BuildContext context, Booking booking) {
    return Column(
      children: [
        _buildDetailRow(
          context,
          'Total Amount',
          '\$${booking.totalAmount.toStringAsFixed(2)}',
          icon: Icons.payment,
          isTotal: true,
        ),
      ],
    );
  }

  Widget _buildTimelineContent(BuildContext context, Booking booking) {
    return Column(
      children: [
        _buildTimelineItem(
          context,
          icon: Icons.add_circle,
          title: 'Booking Created',
          time: booking.createdAt,
          isCompleted: true,
        ),

        if (booking.confirmedAt != null)
          _buildTimelineItem(
            context,
            icon: Icons.check_circle,
            title: 'Booking Confirmed',
            time: booking.confirmedAt,
            isCompleted: true,
          ),

        _buildTimelineItem(
          context,
          icon: Icons.directions_car,
          title: 'Check-in Time',
          time: booking.startDateTime,
          isCompleted:
              booking.status == BookingStatus.completed ||
              booking.status == BookingStatus.confirmed,
        ),

        _buildTimelineItem(
          context,
          icon: Icons.exit_to_app,
          title: 'Check-out Time',
          time: booking.endDateTime,
          isCompleted: booking.status == BookingStatus.completed,
          isLast: booking.cancelledAt == null,
        ),

        if (booking.cancelledAt != null)
          _buildTimelineItem(
            context,
            icon: Icons.cancel,
            title: 'Booking Cancelled',
            time: booking.cancelledAt,
            isCompleted: true,
            isLast: true,
            isCancelled: true,
          ),

        if (booking.hostNotes?.isNotEmpty == true) ...[
          SizedBox(height: 24.h),
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: context.color.primary.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: context.color.primary.withValues(alpha: 0.1),
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.note, color: context.color.primary, size: 18.sp),
                    SizedBox(width: 8.w),
                    Text(
                      'Host Notes',
                      style: context.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: context.color.primary,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                Text(
                  booking.hostNotes!,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.color.onSurfaceVariant,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Color _getStatusColor(BookingStatus status) {
    switch (status) {
      case BookingStatus.pending:
        return Colors.orange;
      case BookingStatus.confirmed:
        return Colors.blue;
      case BookingStatus.completed:
        return Colors.green;
      case BookingStatus.cancelled:
        return Colors.red;
      case BookingStatus.noShow:
        return Colors.red.shade700;
    }
  }

  IconData _getStatusIcon(BookingStatus status) {
    switch (status) {
      case BookingStatus.pending:
        return Icons.schedule;
      case BookingStatus.confirmed:
        return Icons.check_circle;
      case BookingStatus.completed:
        return Icons.done_all;
      case BookingStatus.cancelled:
        return Icons.cancel;
      case BookingStatus.noShow:
        return Icons.person_off;
    }
  }

  String _formatBookingStatus(BookingStatus status) {
    switch (status) {
      case BookingStatus.pending:
        return 'Pending';
      case BookingStatus.confirmed:
        return 'Confirmed';
      case BookingStatus.completed:
        return 'Completed';
      case BookingStatus.cancelled:
        return 'Cancelled';
      case BookingStatus.noShow:
        return 'No Show';
    }
  }

  void _navigateToMessage(Booking booking) {
    MessagingNavigationHelper.navigateToChatRoom(
      context,
      roomId: booking.id,
      currentUserId: booking.renterId,
    );
  }

  Future<void> _downloadInvoice() async {
    try {
      // Show loading indicator
      showLoading(lottieAsset: AppAssets.jsonParkSightLoader);

      // Download invoice using the use case
      final downloadInvoiceUseCase = inject<DownloadInvoiceUseCase>();
      final pdfBytes = await downloadInvoiceUseCase.execute(widget.bookingId);

      hideLoading();

      // Save file to device and share
      await _saveAndSharePdf(pdfBytes);
    } catch (e) {
      hideLoading();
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

  void _showGiveReviewBottomSheet(Booking booking) {
    final listing = _viewModel.getListingDetailsCommand.value;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (context) => GiveReviewBottomSheet(
            bookingId: booking.id,
            listingTitle: listing?.title ?? 'Parking Space',
            onSubmit: (bookingId, rating, reviewText) {
              _submitReview(bookingId, rating, reviewText);
            },
            onSkip: () {
              Navigator.of(context).pop();
            },
          ),
    );
  }

  void _submitReview(String bookingId, int rating, String reviewText) {
    _viewModel.createReviewCommand.executeExact(
      action:
          () => _viewModel.createReview(rating: rating, reviewText: reviewText),
      onLoading: (isLoading) {
        if (isLoading) {
          showLoading(lottieAsset: AppAssets.jsonParkSightLoader);
        } else {
          hideLoading();
        }
      },
      onError: (error) {
        hideLoading();
        onError(Exception(error.toString()));
      },
      onSuccess: (result) {
        hideLoading();

        // Close the bottom sheet
        Navigator.of(context).pop();

        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Review submitted successfully!'),
            backgroundColor: Colors.green,
          ),
        );
      },
    );
  }

  Widget _buildDownloadInvoiceButton(BuildContext context, Booking booking) {
    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 32.h),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: () => _downloadInvoice(),
          icon: Icon(Icons.download, size: 20.sp, color: Colors.white),
          label: Text(
            'Download Invoice',
            style: context.textTheme.titleMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: context.color.primary,
            padding: EdgeInsets.symmetric(vertical: 18.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
            ),
            elevation: 0,
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(
    BuildContext context,
    String label,
    String value, {
    IconData? icon,
    bool isTotal = false,
  }) {
    return Row(
      children: [
        if (icon != null) ...[
          Container(
            width: 32.w,
            height: 32.h,
            decoration: BoxDecoration(
              color: context.color.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(icon, color: context.color.primary, size: 16.sp),
          ),
          SizedBox(width: 12.w),
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: context.textTheme.bodyMedium?.copyWith(
                  color:
                      isTotal
                          ? context.color.onSurface
                          : context.color.onSurfaceVariant,
                  fontWeight: isTotal ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                value,
                style: context.textTheme.titleSmall?.copyWith(
                  color:
                      isTotal ? context.color.primary : context.color.onSurface,
                  fontWeight: isTotal ? FontWeight.w700 : FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTimelineItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required DateTime? time,
    required bool isCompleted,
    bool isLast = false,
    bool isCancelled = false,
  }) {
    final color =
        isCancelled
            ? Colors.red
            : isCompleted
            ? Colors.green
            : Colors.grey;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                shape: BoxShape.circle,
                border: Border.all(color: color, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: color.withValues(alpha: 0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(icon, color: color, size: 20.sp),
            ),
            if (!isLast)
              Container(
                width: 3.w,
                height: 48.h,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2.r),
                ),
                margin: EdgeInsets.symmetric(vertical: 8.h),
              ),
          ],
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: context.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: context.color.onSurface,
                ),
              ),
              if (time != null) ...[
                SizedBox(height: 6.h),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: context.color.surfaceDim,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    _formatDateTime(time),
                    style: context.textTheme.bodySmall?.copyWith(
                      color: context.color.onSurfaceVariant,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
              if (!isLast) SizedBox(height: 24.h),
            ],
          ),
        ),
      ],
    );
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day} ${_getMonthName(dateTime.month)} ${dateTime.year}, ${_formatTime(dateTime)}';
  }

  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour;
    final minute = dateTime.minute;
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    final displayMinute = minute.toString().padLeft(2, '0');
    return '$displayHour:$displayMinute $period';
  }

  String _getMonthName(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[month - 1];
  }

  String _formatBookingType(String bookingType) {
    switch (bookingType.toLowerCase()) {
      case 'hourly':
        return 'Hourly';
      case 'daily':
        return 'Daily';
      case 'weekly':
        return 'Weekly';
      case 'monthly':
        return 'Monthly';
      default:
        return bookingType.toUpperCase();
    }
  }

  void _handleBookingSuccess(Booking booking) async {
    if (booking.status == BookingStatus.completed) {
      _viewModel.getBookingReviewsCommand.execute(
        onSuccess: (reviews) {
          if (reviews.canReview.canReviewHost) {
            _showGiveReviewBottomSheet(booking);
          }
        },
      );
    }
  }
}
