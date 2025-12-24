import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/booking.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/domain/use_case/download_invoice_use_case.dart';
import 'package:music_near_me/app/presentation/modules/messaging/messaging_navigation_helper.dart';
import 'package:music_near_me/app/presentation/modules/parking_details/widget/parking_basic_info.dart';
import 'package:music_near_me/app/presentation/modules/reservations/view_model/reservation_details_view_model.dart';
import 'package:music_near_me/app/presentation/shared/widget/colorable_car_icon.dart';
import 'package:music_near_me/app/presentation/modules/shared/widget/booking_reviews_section.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_app_bar.dart';
import 'package:music_near_me/app/presentation/shared/widget/loader_wrapper.dart';
import 'package:music_near_me/app/presentation/shared/widget/primary_button.dart';
import 'package:music_near_me/app/presentation/shared/widget/secondary_button.dart';
import 'package:music_near_me/app/presentation/shared/widget/decision_dialog.dart';
import 'package:music_near_me/app/presentation/modules/rating_reviews/give_review_bottom_sheet.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/routes/app_routes.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:music_near_me/app/utlis/file_utils.dart';
import 'package:music_near_me/app/utlis/route_ext.dart';
import 'dart:async';
import 'dart:typed_data';
import 'package:share_plus/share_plus.dart';

class ReservationDetailsScreen extends StatefulWidget {
  final String bookingId;

  const ReservationDetailsScreen({super.key, required this.bookingId});

  @override
  State<ReservationDetailsScreen> createState() =>
      _ReservationDetailsScreenState();
}

class _ReservationDetailsScreenState
    extends ScreenState<ReservationDetailsScreen> {
  late final ReservationDetailsViewModel _viewModel = factoryViewModel(
    () => ReservationDetailsViewModel(bookingId: widget.bookingId),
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
        title: 'Reservation Details',
        centerTitle: true,
        backgroundColor: context.color.surface,
        elevation: 0,
      ),
      body: StateBuilder(
        state: _viewModel.getBookingDetailsCommand,
        builder: (context, booking, child) {
          // If booking is still null after loading is complete, show not found
          if (booking == null) {
            return _buildNotFoundState(context);
          }

          // Use the booking from the command state (now guaranteed to be non-null)
          final currentBooking = booking;

          return LoaderWrapper(
            isLoading: _viewModel.getBookingDetailsCommand.isLoading,
            child: Column(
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

                        // Renter Information Section
                        _buildSectionCard(
                          context,
                          title: 'Driver Information',
                          child: _buildRenterInformationContent(
                            context,
                            currentBooking,
                          ),
                        ),
                        SizedBox(height: 16.h),

                        // Reservation & Payment Details Section
                        _buildSectionCard(
                          context,
                          title: 'Reservation & Payment Details',
                          child: _buildReservationDetailsContent(
                            context,
                            currentBooking,
                          ),
                        ),
                        SizedBox(height: 16.h),

                        // Timeline Section
                        _buildSectionCard(
                          context,
                          title: 'Booking Timeline',
                          child: _buildTimelineContent(context, currentBooking),
                        ),

                        // Reviews Section - only show for completed bookings
                        if (currentBooking.status ==
                            BookingStatus.completed) ...[
                          SizedBox(height: 16.h),
                          StateBuilder(
                            state: _viewModel.getBookingReviewsCommand,
                            builder: (context, bookingReviews, _) {
                              return _buildSectionCard(
                                context,
                                title: 'Driver Reviews',
                                child: BookingReviewsSection(
                                  bookingReviews: bookingReviews,
                                  isLoading: _viewModel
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

                // Action Buttons at bottom
                _buildActionButtons(context, currentBooking),
              ],
            ),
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
              '\$${booking.hostPayableAmount.toStringAsFixed(2)}',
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

  void _navigateToMessage() {
    final booking = _viewModel.getBookingDetailsCommand.value;
    if (booking != null) {
      MessagingNavigationHelper.navigateToChatRoom(
        context,
        roomId: booking.id,
        currentUserId: booking.renterId, // Host messaging the renter
      );
    }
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

  Future<void> _showGiveReviewBottomSheet(Booking booking) async {
    final listing = _viewModel.getListingDetailsCommand.value;
    final renterProfile = _viewModel.getRenterDetailsCommand.value;

    await context.pushModalBottomSheet<void>(
      routeName: AppRoutes.giveReview.name,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => GiveReviewBottomSheet(
        bookingId: booking.id,
        listingTitle: listing?.title ?? 'Parking Space',
        driverName: renterProfile?.name,
        driverProfileImage: renterProfile?.profileImageUrl,
        isHostReviewingDriver: true,
        // Host is reviewing the driver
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
      action: () =>
          _viewModel.createReview(rating: rating, reviewText: reviewText),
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

  Widget _buildReservationDetailsContent(
    BuildContext context,
    Booking booking,
  ) {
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
          booking.bookingType,
          icon: Icons.category,
        ),
        SizedBox(height: 16.h),
        _buildDetailRow(
          context,
          'Host Earnings',
          '\$${booking.hostPayableAmount.toStringAsFixed(2)}',
          icon: Icons.payment,
          isTotal: true,
        ),
      ],
    );
  }

  Widget _buildRenterInformationContent(BuildContext context, Booking booking) {
    return StateBuilder(
      state: _viewModel.getRenterDetailsCommand,
      builder: (context, renterProfile, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Driver Profile Section
            if (_viewModel.getRenterDetailsCommand.isLoading) ...[
              _buildRenterProfileShimmer(),
            ] else if (renterProfile != null) ...[
              _buildRenterProfileInfo(context, renterProfile),
            ] else ...[
              // Fallback when renter details not available
              Row(
                children: [
                  CircleAvatar(
                    radius: 22.r,
                    backgroundColor: context.color.primary.withValues(
                      alpha: 0.1,
                    ),
                    child: Icon(
                      Icons.person,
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
                          'Unknown Driver',
                          style: context.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: context.color.onSurface,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          'No rating available',
                          style: context.textTheme.bodySmall?.copyWith(
                            color: context.color.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],

            // Divider between driver and vehicle info
            Padding(
              padding: EdgeInsets.symmetric(vertical: 20.h),
              child: Divider(
                height: 1,
                color: context.color.outline.withValues(alpha: 0.1),
              ),
            ),

            // Vehicle Information Section
            _buildVehicleInfo(context, booking),
          ],
        );
      },
    );
  }

  Widget _buildVehicleInfo(BuildContext context, Booking booking) {
    return Row(
      children: [
        // Vehicle icon section
        Container(
          width: 56.w,
          height: 56.h,
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(
              color: _parseColor(booking.vehicleColor).withValues(alpha: 0.3),
              width: 1.5,
            ),
          ),
          padding: EdgeInsets.all(6.w),
          child: ColorableCarIcon(baseColor: _parseColor(booking.vehicleColor)),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                booking.formattedVehicle,
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: context.color.onSurface,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                booking.vehicleLicensePlate,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.color.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRenterProfileShimmer() {
    return Row(
      children: [
        CircleAvatar(
          radius: 22.r,
          backgroundColor: Colors.grey.shade300,
          child: const CircularProgressIndicator(strokeWidth: 2),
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
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
              SizedBox(height: 8.h),
              Container(
                height: 14.h,
                width: 80.w,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRenterProfileInfo(BuildContext context, Profile renterProfile) {
    return Row(
      children: [
        // Profile image
        CircleAvatar(
          radius: 22.r,
          backgroundImage: renterProfile.profileImageUrl != null
              ? NetworkImage(
                  Fileutlis.getNetworkImagePath(renterProfile.profileImageUrl!),
                )
              : null,
          backgroundColor: Colors.grey.shade300,
          child: renterProfile.profileImageUrl == null
              ? Icon(Icons.person, color: Colors.grey.shade600, size: 24.sp)
              : null,
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                renterProfile.name.isNotEmpty
                    ? renterProfile.name
                    : 'Unknown Driver',
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 4.h),
              Row(
                children: [
                  Icon(Icons.star, size: 14.sp, color: Colors.amber),
                  SizedBox(width: 4.w),
                  Text(
                    '${renterProfile.averageDriverRating} (${renterProfile.totalDriverReviews} reviews)',
                    style: context.textTheme.bodySmall?.copyWith(
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ],
          ),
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

  Widget _buildTimelineItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required DateTime? time,
    required bool isCompleted,
    bool isLast = false,
    bool isCancelled = false,
  }) {
    final color = isCancelled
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

  Widget _buildActionButtons(BuildContext context, Booking booking) {
    final now = DateTime.now();
    final hasEndDatePassed = booking.endDateTime.isBefore(now);
    final isUpcoming =
        booking.status == BookingStatus.confirmed ||
        booking.status == BookingStatus.pending;

    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withAlpha(25),
            spreadRadius: 1,
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Primary action button (Complete/Download)
          SizedBox(
            width: double.infinity,
            child: isUpcoming && hasEndDatePassed
                ? PrimaryButton(
                    text: 'Mark Complete',
                    onPressed: () => _completeReservation(context),
                  )
                : PrimaryButton(
                    text: 'Download Invoice',
                    onPressed: _downloadInvoice,
                  ),
          ),
          // Secondary action button (Message) - only show if not completed
          if (booking.status != BookingStatus.completed) ...[
            SizedBox(height: 12.h),
            SizedBox(
              width: double.infinity,
              child: SecondaryButton(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                onPressed: _navigateToMessage,
                child: Text(
                  'Message Renter',
                  style: context.textTheme.titleMedium,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _completeReservation(BuildContext context) async {
    // Show confirmation dialog using the decision dialog
    final shouldComplete = await context.showDecisionDialog(
      title: 'Complete Reservation',
      description:
          'Are you sure you want to mark this reservation as completed?',
      positiveButtonText: 'Complete',
      negativeButtonText: 'Cancel',
      onPositivePressed: () {},
      onNegativePressed: () {},
    );

    if (shouldComplete == true) {
      _viewModel.completeBookingCommand.execute(
        onSuccess: (booking) async {
          hideLoading();

          // Show success message
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Booking completed successfully'),
                backgroundColor: Colors.green,
              ),
            );
          }

          // Show the review bottom sheet and wait for it to complete
          await _showGiveReviewBottomSheet(booking);

          // Navigate back with success result after review bottom sheet is closed
          if (mounted) {
            // ignore: use_build_context_synchronously
            Navigator.of(context).pop(true);
          }
        },
        onError: (error) {
          hideLoading();
          onError(error);
        },
        onLoading: (isLoading) {
          if (isLoading) {
            showLoading(lottieAsset: AppAssets.jsonParkSightLoader);
          } else {
            hideLoading();
          }
        },
      );
    }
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
                  color: isTotal
                      ? context.color.onSurface
                      : context.color.onSurfaceVariant,
                  fontWeight: isTotal ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                value,
                style: context.textTheme.titleSmall?.copyWith(
                  color: isTotal
                      ? context.color.primary
                      : context.color.onSurface,
                  fontWeight: isTotal ? FontWeight.w700 : FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Color _parseColor(String colorHex) {
    try {
      if (colorHex.startsWith('#')) {
        return Color(int.parse(colorHex.substring(1), radix: 16) + 0xFF000000);
      }
      return Colors.grey;
    } catch (e) {
      return Colors.grey;
    }
  }

  void _handleBookingSuccess(Booking booking) async {
    if (booking.status == BookingStatus.completed) {
      _viewModel.getBookingReviewsCommand.execute(
        onSuccess: (reviews) {
          if (reviews.canReview.canReviewRenter) {
            unawaited(_showGiveReviewBottomSheet(booking));
          }
        },
      );
    }
  }
}
