
import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/presentation/modules/bookings/view_model/bookings_view_model.dart';
import 'package:music_near_me/app/presentation/modules/bookings/widget/completed_booking_list.dart';
import 'package:music_near_me/app/presentation/modules/bookings/widget/upcoming_booking_list.dart';
import 'package:music_near_me/app/presentation/shared/widget/cupertino_tab_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BookingsScreen extends StatefulWidget {
  const BookingsScreen({super.key});

  @override
  State<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends ScreenState<BookingsScreen>
    with SingleTickerProviderStateMixin {
  late final viewModel = factoryViewModel(() => BookingsViewModel());
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 16.h),
            _buildTabBar(),
            Expanded(child: _buildTabContent()),
          ],
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    return CupertinoTabBar(
      controller: _tabController,
      tabs: const ['Upcoming', 'Completed'],
      borderRadius: 25.r,
      showShadow: true,
    );
  }

  Widget _buildTabContent() {
    return TabBarView(
      controller: _tabController,
      children: [
        UpcomingBookingList(
          viewModel: viewModel,
        ),
        CompletedBookingList(
          viewModel: viewModel,
        ),
      ],
    );
  }
}
