import 'dart:async';
  
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/utlis/de_bouncer.dart';
import 'package:music_near_me/app/utlis/log.dart';

import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// A debouncer utility for pagination

/// A complete pagination widget that handles both state management and scroll behavior
class PagingScrollView<T> extends StatefulWidget {
  final Widget Function(BuildContext context) scrollableBuilder;
  final PagingCommandState<T> pagingState;
  final VoidCallback onLoadNextPage;
  final Future<void> Function()? onRefresh;
  final Widget? emptyWidget;
  final Widget? errorWidget;
  final Widget? loadingWidget;

  const PagingScrollView({
    super.key,
    required this.scrollableBuilder,
    required this.pagingState,
    required this.onLoadNextPage,
    this.onRefresh,
    this.emptyWidget,
    this.errorWidget,
    this.loadingWidget,
  });

  @override
  State<PagingScrollView<T>> createState() => _PagingScrollViewState<T>();
}

class _PagingScrollViewState<T> extends State<PagingScrollView<T>> {
  final ScrollController _scrollController = ScrollController();
  late final Debouncer _debouncer;

  @override
  void initState() {
    super.initState();
    // Shorter debounce for more responsive loading
    _debouncer = Debouncer(milliseconds: 300);
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _debouncer.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final position = _scrollController.position;

    // Early exit conditions for better performance
    if (position.maxScrollExtent <= 0) return; // No scrollable content
    if (widget.pagingState.isLoading) return; // Already loading
    if (widget.pagingState.endOfList) return; // No more data

    // Only check on downward scroll for better performance
    if (position.userScrollDirection != ScrollDirection.reverse) return;

    final shouldLoadMore = widget.pagingState.shouldLoadMore(
      position.pixels,
      position.maxScrollExtent,
    );

    // Trigger load more when near the end
    if (shouldLoadMore) {
      _debouncer.run(() {
        // Final state check before triggering
        if (widget.pagingState.canLoadNextPage && !widget.pagingState.isLoading) {
          Log.print('Triggering load more at ${position.pixels}/${position.maxScrollExtent}');
          widget.onLoadNextPage();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return StateBuilder(
      state: widget.pagingState,
      builder: (context, pagingState, _) {
        // Show loading for initial load
        if (widget.pagingState.isInitialLoad && widget.pagingState.isLoading) {
          return widget.loadingWidget ??
              Center(child: CircularProgressIndicator(color: Theme.of(context).primaryColor));
        }

        // Show error if there's an error and no data
        if (widget.pagingState.lastError != null && pagingState.isEmpty) {
          return widget.errorWidget ??
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: dimen_48.sp, color: Colors.red),
                    SizedBox(height: dimen_16.h),
                    Text('Something went wrong', style: Theme.of(context).textTheme.titleMedium),
                    SizedBox(height: dimen_8.h),
                    Text(
                      'Please try again',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey),
                    ),
                  ],
                ),
              );
        }

        // Show empty state if no data and not loading
        if (pagingState.isEmpty && !widget.pagingState.isLoading) {
          return widget.emptyWidget ??
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.inbox_outlined, size: dimen_48.sp, color: Colors.grey),
                    SizedBox(height: dimen_16.h),
                    Text('No items found', style: Theme.of(context).textTheme.titleMedium),
                  ],
                ),
              );
        }

        // Show data with pagination
        Widget scrollView = SingleChildScrollView(
          controller: _scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.only(bottom: dimen_20.h),
          child: Column(
            children: [
              widget.scrollableBuilder(context),
              // Only build footer when needed to reduce rebuilds
              if (!widget.pagingState.endOfList) _buildLoadingFooter(widget.pagingState),
            ],
          ),
        );

        if (widget.onRefresh != null) {
          scrollView = RefreshIndicator(
            onRefresh: () async {
              // Reset pagination state before refresh
              widget.pagingState.reset();
              await widget.onRefresh!();
            },
            child: scrollView,
          );
        }

        return scrollView;
      },
    );
  }

  Widget _buildLoadingFooter(PagingCommandState<T> pagingState) {
    // Only show footer when actually loading to reduce unnecessary renders
    if (!pagingState.isLoading) {
      return const SizedBox.shrink();
    }

    // Log footer state for debugging
    Log.print('Footer: Loading more items...');

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      height: dimen_60.h,
      margin: EdgeInsets.only(bottom: dimen_20.h),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: dimen_20.w,
              height: dimen_20.h,
              child: CircularProgressIndicator(
                color: Theme.of(context).primaryColor,
                strokeWidth: 2.0,
              ),
            ),
            SizedBox(width: dimen_12.w),
            Text(
              'Loading more...',
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: Colors.grey[600], fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
