import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:music_near_me/app/domain/model/listing_category.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';

class EmptyParkingListView extends StatelessWidget {
  final ListingCategory category;
  final String searchQuery;
  final VoidCallback? onClearSearch;
  final VoidCallback? onRefresh;

  const EmptyParkingListView({
    super.key,
    required this.category,
    required this.searchQuery,
    this.onClearSearch,
    this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSearching = searchQuery.isNotEmpty;
    
    return Container(
      width: double.infinity,
      margin: EdgeInsets.all(32.w),
      padding: EdgeInsets.all(32.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: context.color.outline.withValues(alpha: 0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 16.0,
            offset: const Offset(0, 4),
            spreadRadius: 0,
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 32.0,
            offset: const Offset(0, 8),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon with gradient background
          Container(
            width: 100.w,
            height: 100.h,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  _getIconColor(context).withValues(alpha: 0.1),
                  _getIconColor(context).withValues(alpha: 0.05),
                ],
              ),
              borderRadius: BorderRadius.circular(24.r),
            ),
            child: Icon(
              _getIcon(),
              size: 48.sp,
              color: _getIconColor(context),
            ),
          ),
          SizedBox(height: 24.h),
          
          // Title
          Text(
            _getTitle(),
            style: context.textTheme.titleLarge?.copyWith(
              color: context.color.tertiary,
              fontWeight: FontWeight.w600,
              fontSize: 20.sp,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 12.h),
          
          // Description
          Text(
            _getDescription(),
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.color.outline,
              fontSize: 15.sp,
              fontWeight: FontWeight.w400,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 28.h),
          
          // Action buttons
          if (isSearching) ...[
            // Clear search button
            GestureDetector(
              onTap: onClearSearch,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 24.w,
                  vertical: 12.h,
                ),
                decoration: BoxDecoration(
                  color: context.color.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: context.color.primary.withValues(alpha: 0.2),
                    width: 1.5,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.clear,
                      size: 18.sp,
                      color: context.color.primary,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      'Clear Search',
                      style: TextStyle(
                        color: context.color.primary,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ] else ...[
            // Refresh button
            GestureDetector(
              onTap: onRefresh,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 24.w,
                  vertical: 12.h,
                ),
                decoration: BoxDecoration(
                  color: context.color.tertiary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: context.color.tertiary.withValues(alpha: 0.2),
                    width: 1.5,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.refresh,
                      size: 18.sp,
                      color: context.color.tertiary,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      'Refresh',
                      style: TextStyle(
                        color: context.color.tertiary,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  IconData _getIcon() {
    if (searchQuery.isNotEmpty) {
      return Icons.search_off;
    }
    
    switch (category) {
      case ListingCategory.nearby:
        return Icons.location_searching_rounded;
      case ListingCategory.popular:
        return Icons.trending_up_rounded;
    }
  }

  Color _getIconColor(BuildContext context) {
    if (searchQuery.isNotEmpty) {
      return context.color.primary;
    }
    
    switch (category) {
      case ListingCategory.nearby:
        return context.color.tertiary;
      case ListingCategory.popular:
        return context.color.primary;
    }
  }

  String _getTitle() {
    if (searchQuery.isNotEmpty) {
      return 'No Results Found';
    }
    
    switch (category) {
      case ListingCategory.nearby:
        return 'No Nearby Parking';
      case ListingCategory.popular:
        return 'No Popular Spots Yet';
    }
  }

  String _getDescription() {
    if (searchQuery.isNotEmpty) {
      return 'We couldn\'t find any parking spaces matching "$searchQuery". Try adjusting your search terms or clear the search to see all available spots.';
    }
    
    switch (category) {
      case ListingCategory.nearby:
        return 'There are no parking spaces near your current location. Try expanding your search area or check back later.';
      case ListingCategory.popular:
        return 'Popular parking spots will appear here once more drivers start using them. Check back later for trending locations.';
    }
  }
}
