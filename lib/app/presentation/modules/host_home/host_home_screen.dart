import 'package:go_router/go_router.dart';

import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/domain/model/booking.dart';
import 'package:music_near_me/app/domain/model/earnings.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/presentation/modules/host_home/widgets/host_sliver_appbar.dart';
import 'package:music_near_me/app/presentation/modules/host_home/view_model/host_home_view_model.dart';
import 'package:music_near_me/app/presentation/shared/widget/colorable_car_icon.dart';
import 'package:music_near_me/app/presentation/modules/notification/view_model/unread_notification_view_model.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/presentation/styles/colors.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/routes/app_routes.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/data/datasource/remote/end_points.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';

class HostHomeScreen extends StatefulWidget {
  const HostHomeScreen({super.key});

  @override
  State<HostHomeScreen> createState() => _HostHomeScreenState();
}

class _HostHomeScreenState extends ScreenState<HostHomeScreen> {
  late final HostHomeViewModel viewModel = factoryViewModel(
    () => HostHomeViewModel(),
  );
  late final UnreadNotificationViewModel unreadNotificationViewModel =
      factoryViewModel(() => UnreadNotificationViewModel());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.surface,
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          MultiStateBuilder(
            states: [
              viewModel.loadProfileCommand,
              viewModel.loadTodayBookingsCommand,
            ],
            builder: (context, profile, _) {
              return HostSliverAppbar(
                profile: viewModel.loadProfileCommand.value,
                bookingCount:
                    viewModel.loadTodayBookingsCommand.value?.length ?? 0,
                onNotificationTap: () {
                  context.pushNamed(AppRoutes.notification.name);
                },
                onSwitchRole: _handleSwitchRole,
                unreadNotificationViewModel: unreadNotificationViewModel,
              );
            },
          ),
        ],
        body: RefreshIndicator(
          onRefresh: viewModel.refreshData,
          child: Container(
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
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 24.h),

                  // Today's Bookings Section
                  _buildBookingsSection(context),
                  SizedBox(height: 24.h),

                  // Earnings Section
                  _buildEarningsSection(context),
                  SizedBox(height: 24.h),

                  // Stats Section
                  _buildStatsSection(context),
                  SizedBox(height: 24.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBookingsShimmer() {
    return SizedBox(
      height: 220.h, // Increased height to accommodate all content
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: dimen_16.w),
        scrollDirection: Axis.horizontal,
        itemCount: 3,
        separatorBuilder: (_, __) => SizedBox(width: dimen_12.w),
        itemBuilder: (_, index) {
          return Container(
            width: 280.w,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: context.color.primary, width: 1.5.w),
              boxShadow: [
                BoxShadow(
                  color: context.color.primary.withValues(alpha: 0.2),
                  blurRadius: 8.r,
                  offset: Offset(0, 2.h),
                ),
                BoxShadow(
                  color: context.color.primary.withValues(alpha: 0.1),
                  blurRadius: 16.r,
                  offset: Offset(0, 4.h),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildNoBookingsState() {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: dimen_16.w),
      padding: EdgeInsets.all(32.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: context.color.primary.withValues(alpha: 0.3),
          width: 1.5.w,
        ),
        boxShadow: [
          BoxShadow(
            color: context.color.primary.withValues(alpha: 0.15),
            blurRadius: 12.r,
            offset: Offset(0, 4.h),
            spreadRadius: 0,
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8.r,
            offset: Offset(0, 2.h),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Gradient background icon
          Container(
            width: 80.w,
            height: 80.h,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  context.color.primary.withValues(alpha: 0.1),
                  context.color.tertiary.withValues(alpha: 0.05),
                ],
              ),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Icon(
              Icons.event_busy,
              size: 40.sp,
              color: context.color.primary,
            ),
          ),
          SizedBox(height: 20.h),

          // Title
          Text(
            'No bookings today',
            style: context.textTheme.titleLarge?.copyWith(
              color: context.color.tertiary,
              fontWeight: FontWeight.w600,
              fontSize: 18.sp,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8.h),

          // Description
          Text(
            'Your today\'s bookings will appear here',
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.color.primary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              height: 1.4,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildBookingsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            children: [
              Container(
                width: 4.w,
                height: 24.h,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      context.color.primary,
                      context.color.primary.withValues(alpha: 0.6),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                'Today\'s Bookings',
                style: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: context.color.tertiary,
                  fontSize: 20.sp,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 16.h),
        StateBuilder(
          state: viewModel.loadTodayBookingsCommand,
          builder: (context, bookings, _) {
            if (viewModel.loadTodayBookingsCommand.isLoading) {
              return _buildBookingsShimmer();
            } else if (bookings == null || bookings.isEmpty) {
              return _buildNoBookingsState();
            } else {
              return _BookingsCarousel(bookings: bookings);
            }
          },
        ),
      ],
    );
  }

  Widget _buildEarningsSection(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: _DailyEarningsCard(viewModel: viewModel),
    );
  }

  Widget _buildStatsSection(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: _StatsGrid(viewModel: viewModel),
    );
  }

  void _handleSwitchRole() {
    viewModel.switchRoleCommand.execute(
      onLoading: (value) {
        if (value) {
          showLoading(lottieAsset: AppAssets.jsonSwitch);
        } else {
          hideLoading();
        }
      },
      onSuccess: (value) {
        if (value == UserRole.host) {
          context.goNamed(AppRoutes.hostHome.name);
        } else {
          context.goNamed(AppRoutes.driverHome.name);
        }
      },
    );
  }
}

class _BookingsCarousel extends StatelessWidget {
  final List<Booking> bookings;

  const _BookingsCarousel({required this.bookings});

  @override
  Widget build(BuildContext context) {
    // Calculate responsive height based on screen size
    final screenHeight = MediaQuery.of(context).size.height;

    // Adaptive height calculation for different screen densities with buffer
    double dynamicHeight;
    if (screenHeight < 700) {
      // Small/low-density screens - need more space
      dynamicHeight = screenHeight * 0.56; // Increased from 0.55
    } else if (screenHeight < 900) {
      // Medium screens
      dynamicHeight = screenHeight * 0.49; // Increased from 0.48
    } else {
      // Large/high-density screens
      dynamicHeight = screenHeight * 0.43; // Increased from 0.42
    }

    return SizedBox(
      height: dynamicHeight,
      child: ListView.separated(
        padding: EdgeInsets.all(dimen_16.w),
        scrollDirection: Axis.horizontal,
        itemCount: bookings.length,
        separatorBuilder: (_, __) => SizedBox(width: dimen_12.w),
        itemBuilder: (_, index) {
          return _BookingCard(
            booking: bookings[index],
            onTap: () {
              context.pushNamed(
                AppRoutes.reservationDetails.name,
                pathParameters: {'bookingId': bookings[index].id},
              );
            },
          );
        },
      ),
    );
  }
}

class _BookingCard extends StatelessWidget {
  final Booking booking;
  final VoidCallback? onTap;

  const _BookingCard({required this.booking, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 300.w,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.white, Colors.white.withValues(alpha: 0.95)],
          ),
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: context.color.primary.withValues(alpha: 0.2),
            width: 1.5.w,
          ),
          boxShadow: [
            BoxShadow(
              color: context.color.primary.withValues(alpha: 0.15),
              blurRadius: 20.r,
              offset: Offset(0, 8.h),
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10.r,
              offset: Offset(0, 4.h),
            ),
          ],
        ),
        child: Column(
          children: [
            // Header with gradient background
            Container(
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    context.color.primary.withValues(alpha: 0.1),
                    context.color.primary.withValues(alpha: 0.05),
                  ],
                ),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.r),
                  topRight: Radius.circular(20.r),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Date and time with enhanced styling
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: context.color.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Text(
                          _formatDateRange(
                            booking.startDateTime,
                            booking.endDateTime,
                          ),
                          style: context.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: context.color.primary,
                            fontSize: 12.sp,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Text(
                          'Active',
                          style: context.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: Colors.green.shade700,
                            fontSize: 12.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    '${_formatTime(booking.startDateTime)} - ${_formatTime(booking.endDateTime)}',
                    style: context.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: context.color.tertiary,
                      fontSize: 18.sp,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 16.sp,
                        color: context.color.primary,
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        booking.formattedDuration,
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: context.color.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Content section
            Padding(
              padding: EdgeInsets.all(20.w),
              child: Column(
                children: [
                  // Vehicle info with enhanced styling
                  Container(
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: context.color.surface.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: context.color.outline.withValues(alpha: 0.1),
                        width: 1.w,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 50.w,
                          height: 50.h,
                          decoration: BoxDecoration(
                            color: context.color.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(
                              color: context.color.primary.withValues(
                                alpha: 0.2,
                              ),
                              width: 1.w,
                            ),
                          ),
                          child: ColorableCarIcon(
                            baseColor: _parseColor(booking.vehicleColor),
                            width: 30.w,
                            height: 30.h,
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${booking.vehicleBrand} ${booking.vehicleModel}',
                                style: context.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: context.color.tertiary,
                                  fontSize: 16.sp,
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                booking.vehicleLicensePlate.isNotEmpty
                                    ? booking.vehicleLicensePlate
                                    : 'License N/A',
                                style: context.textTheme.bodyMedium?.copyWith(
                                  color: context.color.primary,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 16.h),

                  // Earnings with enhanced styling
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 12.h,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          Colors.green.withValues(alpha: 0.1),
                          Colors.green.withValues(alpha: 0.05),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: Colors.green.withValues(alpha: 0.2),
                        width: 1.w,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.attach_money,
                              color: Colors.green.shade700,
                              size: 20.sp,
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              'Earnings',
                              style: context.textTheme.bodyMedium?.copyWith(
                                color: Colors.green.shade700,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          '\$${booking.hostPayableAmount.toStringAsFixed(2)}',
                          style: context.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: Colors.green.shade700,
                            fontSize: 20.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour;
    final minute = dateTime.minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    return '$displayHour:$minute $period';
  }

  String _formatDateRange(DateTime startDateTime, DateTime endDateTime) {
    final startDate = DateTime(
      startDateTime.year,
      startDateTime.month,
      startDateTime.day,
    );
    final endDate = DateTime(
      endDateTime.year,
      endDateTime.month,
      endDateTime.day,
    );

    // If same day, use single date format
    if (startDate == endDate) {
      return _formatSingleDate(startDateTime);
    }

    // Multi-day booking - show date range
    final startFormatted = _formatSingleDate(startDateTime);
    final endFormatted = _formatSingleDate(endDateTime);

    return '$startFormatted - $endFormatted';
  }

  String _formatSingleDate(DateTime dateTime) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));
    final bookingDate = DateTime(dateTime.year, dateTime.month, dateTime.day);

    if (bookingDate == today) {
      return 'Today';
    } else if (bookingDate == tomorrow) {
      return 'Tomorrow';
    } else {
      // Format as "Mon, Jan 15"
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
      const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

      final weekday = weekdays[dateTime.weekday - 1];
      final month = months[dateTime.month - 1];
      final day = dateTime.day;

      return '$weekday, $month $day';
    }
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
}

class _DailyEarningsCard extends StatelessWidget {
  final HostHomeViewModel viewModel;

  const _DailyEarningsCard({required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return StateBuilder(
      state: viewModel.loadEarningsCommand,
      builder: (context, earnings, _) {
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.white, Colors.white.withValues(alpha: 0.95)],
            ),
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(
              color: context.color.primary.withValues(alpha: 0.2),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: context.color.primary.withValues(alpha: 0.15),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              // Header with gradient background
              Container(
                padding: EdgeInsets.all(24.w),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      context.color.primary.withValues(alpha: 0.1),
                      context.color.primary.withValues(alpha: 0.05),
                    ],
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24.r),
                    topRight: Radius.circular(24.r),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 50.w,
                      height: 50.h,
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
                      child: Icon(
                        Icons.trending_up,
                        color: Colors.white,
                        size: 24.sp,
                      ),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Seven Days Earnings',
                            style: context.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: context.color.tertiary,
                              fontSize: 20.sp,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            'Track your weekly performance',
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: context.color.primary,
                              fontSize: 14.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Content section
              Padding(
                padding: EdgeInsets.all(24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Show loading shimmer or actual earnings
                    if (viewModel.loadEarningsCommand.isLoading) ...[
                      _buildEarningsShimmer(context),
                    ] else if (earnings != null) ...[
                      _buildEarningsContent(context, earnings),
                    ] else ...[
                      _buildErrorState(context),
                    ],
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEarningsShimmer(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Shimmer for earnings amount
        Container(
          height: 40.h,
          width: 120.w,
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
        SizedBox(height: 4.h),

        // Shimmer for percentage
        Container(
          height: 16.h,
          width: 80.w,
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(4.r),
          ),
        ),
        SizedBox(height: dimen_16.h),

        // Shimmer for chart
        SizedBox(
          height: 150.h,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(7, (i) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    height: 12.h,
                    width: 20.w,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Container(
                    width: 26.w,
                    height: (20 + (i * 8)).h.clamp(8.h, 80.h),
                    // Varying heights with minimum
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Container(
                    height: 12.h,
                    width: 20.w,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  ),
                ],
              );
            }),
          ),
        ),
      ],
    );
  }

  Widget _buildEarningsContent(BuildContext context, Earnings earnings) {
    final bars = earnings.chartValues;
    final days = earnings.dailyBreakdown
        .map((DailyEarning e) => e.dayOfWeek)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          earnings.formattedSevenDaysEarnings,
          style: context.textTheme.displaySmall?.copyWith(
            fontWeight: FontWeight.w800,
            color: primaryTextColor,
          ),
        ),
        SizedBox(height: 4.h),
        Row(
          children: [
            Text(
              'Last 7 Days ',
              style: TextStyle(color: context.color.primary, fontSize: 12.sp),
            ),
            Text(
              earnings.weeklyPercentageChange,
              style: TextStyle(
                color: Colors.green.shade600,
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        SizedBox(height: dimen_16.h),
        SizedBox(
          height: 150.h,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(bars.length, (i) {
              // Calculate height based on earnings value
              final maxEarnings = bars.isNotEmpty
                  ? bars.reduce((double a, double b) => a > b ? a : b)
                  : 100.0;

              // Show a small bar for zero values to make UI look nice
              final height = bars[i] == 0
                  ? 8
                        .h // Small bar for zero values
                  : maxEarnings > 0
                  ? (bars[i] / maxEarnings * 100.h).clamp(
                      8.h,
                      100.h,
                    ) // Ensure minimum 8.h height
                  : 8.h; // Fallback minimum height

              return Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    '\$${bars[i].toInt()}',
                    style: TextStyle(
                      fontSize: 10.sp,
                      color: context.color.primary,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Container(
                    width: 26.w,
                    height: height,
                    decoration: BoxDecoration(
                      color: bars[i] == 0
                          ? context.color.primary.withValues(
                              alpha: 0.3,
                            ) // Lighter color for zero values
                          : context.color.primary,
                      // Full color for non-zero values
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    days.length > i ? days[i] : 'N/A',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: context.color.primary,
                    ),
                  ),
                ],
              );
            }),
          ),
        ),
      ],
    );
  }

  Widget _buildErrorState(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '\$0',
          style: context.textTheme.displaySmall?.copyWith(
            fontWeight: FontWeight.w800,
            color: primaryTextColor,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          'Unable to load earnings data',
          style: TextStyle(color: Colors.red.shade600, fontSize: 12.sp),
        ),
      ],
    );
  }
}

class _StatsGrid extends StatelessWidget {
  final HostHomeViewModel viewModel;

  const _StatsGrid({required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return StateBuilder(
      state: viewModel.loadDashboardStatsCommand,
      builder: (context, dashboardStats, _) {
        final items = [
          _StatItem(
            title: viewModel.getStatsItem('totalBookings')['title'] as String,
            value: viewModel.getStatsItem('totalBookings')['value'] as String,
            delta: viewModel.getStatsItem('totalBookings')['delta'] as String,
            deltaUp: viewModel.getStatsItem('totalBookings')['deltaUp'] as bool,
            icon: Icons.book_online,
            color: context.color.primary,
            isLoading: viewModel.loadDashboardStatsCommand.isLoading,
          ),
          _StatItem(
            title:
                viewModel.getStatsItem('completedBookings')['title'] as String,
            value:
                viewModel.getStatsItem('completedBookings')['value'] as String,
            delta:
                viewModel.getStatsItem('completedBookings')['delta'] as String,
            deltaUp:
                viewModel.getStatsItem('completedBookings')['deltaUp'] as bool,
            icon: Icons.check_circle,
            color: Colors.green,
            isLoading: viewModel.loadDashboardStatsCommand.isLoading,
          ),
          _StatItem(
            title: viewModel.getStatsItem('totalEarnings')['title'] as String,
            value: viewModel.getStatsItem('totalEarnings')['value'] as String,
            delta: viewModel.getStatsItem('totalEarnings')['delta'] as String,
            deltaUp: viewModel.getStatsItem('totalEarnings')['deltaUp'] as bool,
            icon: Icons.attach_money,
            color: Colors.orange,
            isLoading: viewModel.loadDashboardStatsCommand.isLoading,
          ),
          _StatItem(
            title: viewModel.getStatsItem('activeListings')['title'] as String,
            value: viewModel.getStatsItem('activeListings')['value'] as String,
            delta: viewModel.getStatsItem('activeListings')['delta'] as String,
            deltaUp:
                viewModel.getStatsItem('activeListings')['deltaUp'] as bool,
            icon: Icons.location_on,
            color: Colors.blue,
            isLoading: viewModel.loadDashboardStatsCommand.isLoading,
          ),
        ];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section header
            Row(
              children: [
                Container(
                  width: 4.w,
                  height: 24.h,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        context.color.primary,
                        context.color.primary.withValues(alpha: 0.6),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
                SizedBox(width: 12.w),
                Text(
                  'Performance Overview',
                  style: context.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: context.color.tertiary,
                    fontSize: 20.sp,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),

            // Stats in rows and columns
            Column(
              children: [
                // First row - 2 items
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          // Switch to bookings tab (index 1) programmatically
                          final shell = StatefulNavigationShell.of(context);
                          shell.goBranch(2);
                        },
                        child: _StatTile(item: items[0]),
                      ),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          // Switch to bookings tab (index 1) programmatically
                          final shell = StatefulNavigationShell.of(context);
                          shell.goBranch(2);
                        },
                        child: _StatTile(item: items[1]),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
                // Second row - 2 items
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          // Navigate to earnings webview
                          context.pushNamed(
                            AppRoutes.webView.name,
                            extra: {
                              'url': ApiRoutes.webview.hostEarnings,
                              'title': 'Earnings Dashboard',
                            },
                          );
                        },
                        child: _StatTile(item: items[2]),
                      ),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          // Switch to listings tab (index 1) programmatically
                          final shell = StatefulNavigationShell.of(context);
                          shell.goBranch(1);
                        },
                        child: _StatTile(item: items[3]),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _StatItem {
  final String title;
  final String value;
  final String delta;
  final bool deltaUp;
  final IconData icon;
  final Color color;
  final bool isLoading;

  _StatItem({
    required this.title,
    required this.value,
    required this.delta,
    required this.deltaUp,
    required this.icon,
    required this.color,
    this.isLoading = false,
  });
}

class _StatTile extends StatelessWidget {
  final _StatItem item;

  const _StatTile({required this.item});

  @override
  Widget build(BuildContext context) {
    final Color deltaColor = item.deltaUp
        ? Colors.green.shade600
        : Colors.red.shade600;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.white, Colors.white.withValues(alpha: 0.95)],
        ),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: item.color.withValues(alpha: 0.2),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: item.color.withValues(alpha: 0.15),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon and title row
            Row(
              children: [
                Container(
                  width: 40.w,
                  height: 40.h,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [item.color, item.color.withValues(alpha: 0.8)],
                    ),
                    borderRadius: BorderRadius.circular(10.r),
                    boxShadow: [
                      BoxShadow(
                        color: item.color.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(item.icon, color: Colors.white, size: 20.sp),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    item.title,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.color.primary,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),

            SizedBox(height: 16.h),

            // Value with shimmer loading (Most Important - Largest)
            if (item.isLoading) ...[
              Container(
                height: 36.h,
                width: 100.w,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(6.r),
                ),
              ),
            ] else ...[
              Text(
                item.value,
                style: context.textTheme.displaySmall?.copyWith(
                  color: item.color,
                  fontWeight: FontWeight.w800,
                  fontSize: 28.sp,
                ),
              ),
            ],

            SizedBox(height: 12.h),

            // Delta with shimmer loading (Least Important - Smallest)
            if (item.isLoading) ...[
              Container(
                height: 18.h,
                width: 60.w,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
            ] else ...[
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: deltaColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(
                    color: deltaColor.withValues(alpha: 0.2),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      item.deltaUp ? Icons.arrow_upward : Icons.arrow_downward,
                      size: 14.sp,
                      color: deltaColor,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      item.delta,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: deltaColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
