import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/domain/model/booking_data.dart';
import 'package:music_near_me/app/presentation/shared/widget/primary_button.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_app_bar.dart';
import 'package:music_near_me/app/presentation/modules/parking_details/widget/parking_basic_info.dart';
import 'package:music_near_me/app/presentation/modules/booking_summary/view_model/booking_summary_view_model.dart';
import 'package:music_near_me/app/presentation/modules/vehicles/widgets/vehicles_list_item.dart';
import 'package:music_near_me/app/presentation/modules/payment_method/widget/payment_method_card.dart';
import 'package:music_near_me/app/presentation/modules/payment_method/view_model/payment_method_view_model.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/presentation/styles/colors.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class BookingSummaryScreen extends StatefulWidget {
  final BookingData bookingData;

  const BookingSummaryScreen({super.key, required this.bookingData});

  @override
  State<BookingSummaryScreen> createState() => _BookingSummaryScreenState();
}

class _BookingSummaryScreenState extends ScreenState<BookingSummaryScreen> {
  late final BookingSummaryViewModel _viewModel = factoryViewModel(
    () => BookingSummaryViewModel(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.surface,
      appBar: CustomAppBar(
        title: 'Review Summary',
        centerTitle: true,
        backgroundColor: context.color.surface,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(dimen_24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Parking Information Section
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(
                        color: context.color.primary.withValues(alpha: 0.3),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: context.color.primary.withValues(alpha: 0.15),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(dimen_16.w),
                      child: ParkingBasicInfo(
                        listing: widget.bookingData.listing,
                        showSendButton: false,
                        showPadding: false,
                      ),
                    ),
                  ),

                  SizedBox(height: dimen_24.h),

                  // Booking Details Section
                  _buildBookingDetailsSection(context),

                  SizedBox(height: dimen_24.h),

                  // Vehicle Information Section
                  _buildVehicleSection(context),

                  SizedBox(height: dimen_24.h),

                  // Payment Details Section
                  _buildPaymentDetailsSection(
                    context,
                    widget.bookingData.price.totalAmount,
                  ),

                  SizedBox(height: dimen_24.h),

                  // Payment Method Section
                  _buildPaymentMethodSection(context),
                  
                  SizedBox(height: dimen_32.h),
                ],
              ),
            ),
          ),

          // Continue Button
          Container(
            padding: EdgeInsets.all(dimen_24.w),
            decoration: BoxDecoration(
              color: context.color.surface,
              border: Border(
                top: BorderSide(
                  color: context.color.primary.withValues(alpha: 0.2),
                  width: 1,
                ),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 8,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: SafeArea(
              child: SizedBox(
                width: double.infinity,
                child: StateBuilder(
                  state: _viewModel.createBookingCommand,
                  builder: (context, state,_) {
                    return PrimaryButton(
                      text: 'Continue',
                      onPressed: () {
                        _viewModel.setBookingData(widget.bookingData);
                        _viewModel.createBookingCommand.execute(
                          onLoading: (isLoading) {
                            if (isLoading) {
                              showLoading(lottieAsset: AppAssets.jsonParkSightLoader);
                            } else {
                              hideLoading();
                            }
                          },
                          onError: (error) {
                            hideLoading();
                            onError(error);
                          },
                          onSuccess: (result) {
                            hideLoading();
                            if (result.isSuccess) {
                              context.pushNamed(
                                AppRoutes.bookingSuccessful.name,
                                extra: result.booking.id, // Pass the booking ID
                              );
                            } else {
                              // Show error message from server
                              if (mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(result.message),
                                    backgroundColor: context.color.error,
                                  ),
                                );
                              }
                            }
                          },
                        );
                      },
                      padding: EdgeInsets.symmetric(vertical: dimen_16.h),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookingDetailsSection(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(dimen_20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: context.color.primary.withValues(alpha: 0.3),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: context.color.primary.withValues(alpha: 0.15),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Booking Details',
            style: context.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: context.color.tertiary,
              fontSize: 20.sp,
            ),
          ),
          SizedBox(height: dimen_20.h),
          _buildDetailRow(
            context,
            'Arriving Time',
            _formatDateTime(widget.bookingData.startDateTime),
          ),
          SizedBox(height: dimen_16.h),
          _buildDetailRow(
            context,
            'Exit Time',
            _formatDateTime(widget.bookingData.endDateTime),
          ),
          SizedBox(height: dimen_16.h),
          _buildDetailRow(context, 'Slot', '1'),
        ],
      ),
    );
  }

  Widget _buildVehicleSection(BuildContext context) {
    final vehicle = widget.bookingData.vehicle;
    
    if (vehicle == null) {
      return const SizedBox.shrink();
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: context.color.primary.withValues(alpha: 0.3),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: context.color.primary.withValues(alpha: 0.15),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          VehiclesListItem(
            vehicle: vehicle,
            onTap: null, // Read-only in summary
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentDetailsSection(BuildContext context, double totalAmount) {
    return Container(
      padding: EdgeInsets.all(dimen_20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: context.color.primary.withValues(alpha: 0.3),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: context.color.primary.withValues(alpha: 0.15),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Booking Type and Duration
          Text(
            'Pricing Breakdown',
            style: context.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: context.color.tertiary,
              fontSize: 20.sp,
            ),
          ),
          SizedBox(height: dimen_20.h),

        _buildDetailRow(
          context,
          'Booking Type',
          _formatBookingType(widget.bookingData.price.bookingType),
        ),
        SizedBox(height: dimen_12.h),
        _buildDetailRow(context, 'Total Duration', _formatTotalDuration()),
        SizedBox(height: dimen_16.h),

        // Time Breakdown
        if (_hasTimeBreakdown()) ...[
          Text(
            'Duration Breakdown',
            style: context.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
              color: darkGrey,
            ),
          ),
          SizedBox(height: dimen_8.h),
          ..._buildTimeBreakdownRows(context),
          SizedBox(height: dimen_16.h),
        ],

        // Line Items (Pricing breakdown)
        Text(
          'Price Details',
          style: context.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
            color: darkGrey,
          ),
        ),
        SizedBox(height: dimen_8.h),
        ..._buildLineItemRows(context),
        SizedBox(height: dimen_12.h),

        _buildDetailRow(
          context,
          'Subtotal',
          '\$${widget.bookingData.price.subtotal.toStringAsFixed(2)}',
        ),
        SizedBox(height: dimen_12.h),

        // Service Fees
        _buildDetailRow(
          context,
          'Service Fee (${(widget.bookingData.price.driverServiceFeePercentage * 100).toInt()}%)',
          '\$${widget.bookingData.price.driverServiceFee.toStringAsFixed(2)}',
        ),
        SizedBox(height: dimen_12.h),

        // Tax (if applicable)
        if (widget.bookingData.price.additionalTax > 0) ...[
          _buildDetailRow(
            context,
            'Tax (${(widget.bookingData.price.taxPercentage * 100).toInt()}%)',
            '\$${widget.bookingData.price.additionalTax.toStringAsFixed(2)}',
          ),
          SizedBox(height: dimen_12.h),
        ],

        Divider(height: dimen_24.h, color: outlineColor),

        _buildDetailRow(
          context,
          'Total Amount',
          '\$${totalAmount.toStringAsFixed(2)}',
          isTotal: true,
        ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethodSection(BuildContext context) {
    final paymentMethod = widget.bookingData.paymentMethod;
    
    if (paymentMethod == null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Payment Method',
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: context.color.tertiary,
              fontSize: 18.sp,
            ),
          ),
          SizedBox(height: dimen_16.h),
          Container(
            padding: EdgeInsets.all(dimen_24.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: context.color.primary.withValues(alpha: 0.3),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: context.color.primary.withValues(alpha: 0.15),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Center(
              child: Column(
                children: [
                  Icon(
                    Icons.payment_outlined,
                    size: 48.sp,
                    color: context.color.primary,
                  ),
                  SizedBox(height: dimen_12.h),
                  Text(
                    'No payment method selected',
                    style: context.textTheme.titleMedium?.copyWith(
                      color: context.color.tertiary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Payment Method',
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
            color: context.color.tertiary,
            fontSize: 18.sp,
          ),
        ),
        SizedBox(height: dimen_16.h),
        PaymentMethodCard(
          paymentMethod: paymentMethod,
          viewModel: PaymentMethodViewModel(), // Create a new instance for display
          isSelected: true, // Show as selected in summary
          onTap: () {}, // No action in summary
        ),
      ],
    );
  }

  Widget _buildDetailRow(
    BuildContext context,
    String label,
    String value, {
    bool isTotal = false,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: dimen_8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              label,
              style: context.textTheme.bodyMedium?.copyWith(
                color: isTotal ? context.color.tertiary : context.color.primary,
                fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500,
                fontSize: isTotal ? 16.sp : 14.sp,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(width: dimen_16.w),
          Text(
            value,
            style: context.textTheme.bodyMedium?.copyWith(
              color: isTotal ? context.color.primary : context.color.tertiary,
              fontWeight: isTotal ? FontWeight.w700 : FontWeight.w600,
              fontSize: isTotal ? 18.sp : 14.sp,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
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

  String _formatTotalDuration() {
    final totalHours = widget.bookingData.price.totalHours;
    if (totalHours < 24) {
      return '$totalHours hour${totalHours == 1 ? '' : 's'}';
    } else {
      final days = totalHours ~/ 24;
      final hours = totalHours % 24;
      if (hours == 0) {
        return '$days day${days == 1 ? '' : 's'}';
      } else {
        return '$days day${days == 1 ? '' : 's'}, $hours hour${hours == 1 ? '' : 's'}';
      }
    }
  }

  bool _hasTimeBreakdown() {
    final breakdown = widget.bookingData.price.breakdown;
    return breakdown.hasBreakdown;
  }

  List<Widget> _buildTimeBreakdownRows(BuildContext context) {
    final breakdown = widget.bookingData.price.breakdown;
    final List<Widget> rows = [];

    if (breakdown.months > 0) {
      rows.add(_buildDetailRow(context, 'Months', '${breakdown.months}'));
      rows.add(SizedBox(height: dimen_8.h));
    }
    if (breakdown.weeks > 0) {
      rows.add(_buildDetailRow(context, 'Weeks', '${breakdown.weeks}'));
      rows.add(SizedBox(height: dimen_8.h));
    }
    if (breakdown.days > 0) {
      rows.add(_buildDetailRow(context, 'Days', '${breakdown.days}'));
      rows.add(SizedBox(height: dimen_8.h));
    }
    if (breakdown.hours > 0) {
      rows.add(_buildDetailRow(context, 'Hours', '${breakdown.hours}'));
      rows.add(SizedBox(height: dimen_8.h));
    }

    // Remove the last SizedBox if there are rows
    if (rows.isNotEmpty) {
      rows.removeLast();
    }

    return rows;
  }

  List<Widget> _buildLineItemRows(BuildContext context) {
    final lineItems = widget.bookingData.price.lineItems;
    final breakdown = widget.bookingData.price.breakdown;
    final List<Widget> rows = [];

    if (lineItems.monthly > 0) {
      rows.add(
        _buildDetailRow(
          context,
          '${breakdown.months} month(s) × \$${widget.bookingData.price.monthlyRate.toStringAsFixed(2)}',
          '\$${lineItems.monthly.toStringAsFixed(2)}',
        ),
      );
      rows.add(SizedBox(height: dimen_8.h));
    }
    if (lineItems.weekly > 0) {
      rows.add(
        _buildDetailRow(
          context,
          '${breakdown.weeks} week(s) × \$${widget.bookingData.price.weeklyRate.toStringAsFixed(2)}',
          '\$${lineItems.weekly.toStringAsFixed(2)}',
        ),
      );
      rows.add(SizedBox(height: dimen_8.h));
    }
    if (lineItems.daily > 0) {
      rows.add(
        _buildDetailRow(
          context,
          '${breakdown.days} day(s) × \$${widget.bookingData.price.dailyRate.toStringAsFixed(2)}',
          '\$${lineItems.daily.toStringAsFixed(2)}',
        ),
      );
      rows.add(SizedBox(height: dimen_8.h));
    }
    if (lineItems.hourly > 0) {
      rows.add(
        _buildDetailRow(
          context,
          '${breakdown.hours} hour(s) × \$${widget.bookingData.price.hourlyRate.toStringAsFixed(2)}',
          '\$${lineItems.hourly.toStringAsFixed(2)}',
        ),
      );
      rows.add(SizedBox(height: dimen_8.h));
    }

    // Remove the last SizedBox if there are rows
    if (rows.isNotEmpty) {
      rows.removeLast();
    }

    return rows;
  }

}
