  
import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/presentation/modules/reservations/view_model/reservations_view_model.dart';
import 'package:music_near_me/app/presentation/modules/reservations/widget/completed_reservations_list.dart';
import 'package:music_near_me/app/presentation/modules/reservations/widget/upcoming_reservations_list.dart';
import 'package:music_near_me/app/presentation/shared/widget/cupertino_tab_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReservationsScreen extends StatefulWidget {
  const ReservationsScreen({super.key});

  @override
  State<ReservationsScreen> createState() => _ReservationsScreenState();
}

class _ReservationsScreenState extends ScreenState<ReservationsScreen>
    with SingleTickerProviderStateMixin {
  late final ReservationsViewModel viewModel = factoryViewModel(() => ReservationsViewModel());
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
        UpcomingReservationsList(
          viewModel: viewModel,
        ),
        CompletedReservationsList(
          viewModel: viewModel,
        ),
      ],
    );
  }
}
