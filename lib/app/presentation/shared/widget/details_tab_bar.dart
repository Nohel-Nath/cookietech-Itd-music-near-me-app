  
import 'package:music_near_me/app/presentation/shared/widget/details_tab_indicator.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DetailsTabBar extends StatelessWidget {
  final TabController controller;
  final List<String> tabs;
  final double indicatorWidth;

  const DetailsTabBar({
    super.key,
    required this.controller,
    required this.tabs,
    this.indicatorWidth = 98,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      child: TabBar(
        controller: controller,
        indicatorColor: context.color.primary,
        labelColor: context.color.primary,
        unselectedLabelColor: context.color.tertiary,
        indicatorWeight: 3,
        indicator: DetailsTabIndicator(
          color: context.color.primary,
          width: indicatorWidth.w,
        ),
        tabs: tabs.map((tab) => Tab(text: tab)).toList(),
      ),
    );
  }
}
