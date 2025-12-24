  
import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/presentation/modules/reservations/view_model/reservations_view_model.dart';
import 'package:music_near_me/app/presentation/modules/reservations/widget/reservation_card.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/presentation/shared/widget/paging_scroll_view.dart';
import 'package:go_router/go_router.dart';

class CompletedReservationsList extends StatefulWidget {
  final ReservationsViewModel viewModel;

  const CompletedReservationsList({super.key, required this.viewModel});

  @override
  State<CompletedReservationsList> createState() => _CompletedReservationsListState();
}

class _CompletedReservationsListState extends ScreenState<CompletedReservationsList> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initialize();
    });
  }

  void _initialize() async {
    widget.viewModel.completedBookingsCommand.execute(
      onLoading: (isLoading) {
        if (isLoading) {
          showLoading(lottieAsset: AppAssets.jsonParkSightLoader);
        }
      },
      onError: onError,
      onSuccess: (reservations) {
        hideLoading();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return PagingScrollView(
      pagingState: widget.viewModel.completedBookingsCommand,
      onLoadNextPage:
          () => widget.viewModel.completedBookingsCommand.executeNext(),
      onRefresh: () async {
        widget.viewModel.completedBookingsCommand.refresh(
          onLoading: (isLoading) {
            if (isLoading) {
              showLoading(lottieAsset: AppAssets.jsonParkSightLoader);
            }
          },
          onError: onError,
          onSuccess: (reservations) {
            hideLoading();
          },
        );
      },
      emptyWidget: _buildEmptyState(),
      scrollableBuilder: (context) {
        return StateBuilder(
          state: widget.viewModel.completedBookingsCommand,
          builder: (context, reservations, _) {
            return ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.all(dimen_16.w),
              itemCount: reservations.length,
              separatorBuilder: (context, index) => SizedBox(height: 16.h),
              itemBuilder: (context, index) {
                final booking = reservations[index];
                return ReservationCard(
                  booking: booking,
                  userProfile: widget.viewModel.profile,
                  index: index,
                  showMessageIcon: false,
                  onRefresh: () {
                    // Refresh both lists after any updates
                    widget.viewModel.refreshUpcomingBookings();
                    widget.viewModel.refreshCompletedBookings();
                  },
                );
              },
            );
          },
        );
      },
    );
  }

  Widget _buildEmptyState() {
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
                borderRadius: BorderRadius.circular(60.r),
              ),
              child: Icon(
                Icons.history_outlined,
                size: 48.sp,
                color: context.color.primary,
              ),
            ),
            SizedBox(height: 24.h),
            Text(
              'No completed reservations',
              style: context.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: context.color.onSurface,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              'Completed bookings from drivers will appear here once they finish using your parking spots',
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.color.onSurfaceVariant,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 32.h),
            ElevatedButton(
              onPressed: () {
                // Navigate to listings tab to add new listing
                final shell = StatefulNavigationShell.of(context);
                shell.goBranch(1);
              },
              child: Text(
                'Go to Listings',
                style: context.textTheme.labelLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: context.color.primary,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(
                  horizontal: 24.w,
                  vertical: 12.h,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                elevation: 2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
