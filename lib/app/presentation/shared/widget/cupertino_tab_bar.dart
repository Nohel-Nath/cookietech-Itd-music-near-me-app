import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:music_near_me/app/utlis/context_ext.dart';




class CupertinoTabBar extends StatelessWidget {
  final TabController controller;
  final List<String> tabs;
  final Color? backgroundColor;
  final Color? indicatorColor;
  final Color? selectedLabelColor;
  final Color? unselectedLabelColor;
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;
  final bool showShadow;

  const CupertinoTabBar({
    super.key,
    required this.controller,
    required this.tabs,
    this.backgroundColor,
    this.indicatorColor,
    this.selectedLabelColor,
    this.unselectedLabelColor,
    this.padding,
    this.borderRadius,
    this.showShadow = true,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = backgroundColor ?? context.color.surfaceDim;
    final indicColor = indicatorColor ?? context.color.primary;
    final selectedColor = selectedLabelColor ?? Colors.white;
    final unselectedColor = unselectedLabelColor ?? context.color.tertiary;
    final radius = borderRadius ?? 25.r;

    return Container(
      margin: padding ?? EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: showShadow
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 12,
                  offset: const Offset(0, 3),
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.02),
                  blurRadius: 24,
                  offset: const Offset(0, 6),
                ),
              ]
            : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Container(
          height: 44.h,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(radius),
          ),
          child: TabBar(
            controller: controller,
            indicatorSize: TabBarIndicatorSize.tab,
            dividerColor: Colors.transparent,
            indicator: BoxDecoration(
              color: indicColor,
              borderRadius: BorderRadius.circular(radius - 4.r),
            ),
            labelColor: selectedColor,
            unselectedLabelColor: unselectedColor,
            labelStyle: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
            ),
            unselectedLabelStyle: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
            ),
            indicatorPadding: EdgeInsets.all(4.w),
            tabs: tabs.map((tab) => Tab(
              child: Text(
                tab,
                style: TextStyle(fontSize: 16.sp),
              ),
            )).toList(),
          ),
        ),
      ),
    );
  }
}