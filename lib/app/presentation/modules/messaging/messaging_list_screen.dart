import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/domain/model/messaging/room.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_app_bar.dart';
import 'package:music_near_me/app/presentation/shared/widget/loader.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/utlis/log.dart';
import 'messaging_navigation_helper.dart';
import 'view_model/messaging_list_view_model.dart';

class MessagingListScreen extends StatefulWidget {
  final String userId;

  const MessagingListScreen({super.key, required this.userId});

  @override
  State<MessagingListScreen> createState() => _MessagingListScreenState();
}

class _MessagingListScreenState extends State<MessagingListScreen> {
  late final MessagingListViewModel viewModel = MessagingListViewModel();

  @override
  void initState() {
    super.initState();
    viewModel.initialize(widget.userId);
    Log.debug('MessagingListScreen initState');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.surface,
      appBar: CustomAppBar(
        backgroundColor: context.color.surface,
        title: 'Messages',
        showBackButton: true,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => viewModel.refresh(widget.userId),
          ),
        ],
      ),
      body: MultiStateBuilder(
        states: [
          viewModel.roomsState,
          viewModel.isLoadingState,
          viewModel.errorState,
        ],
        builder: (context, values, __) {
          final rooms = values[0] as List<Room>;
          final isLoading = values[1] as bool;
          final error = values[2] as String?;

          if (isLoading) {
            return const Center(child: Loader(size: dimen_56));
          }

          if (error != null) {
            return _buildErrorState(context);
          }

          if (rooms.isEmpty) {
            return _buildEmptyState(context);
          }

          return _buildRoomsList(context, rooms);
        },
      ),
    );
  }

  Widget _buildErrorState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: dimen_64.sp,
            color: context.color.error,
          ),
          SizedBox(height: dimen_16.h),
          Text(
            'Failed to load messages',
            style: context.textTheme.titleMedium?.copyWith(
              color: context.color.error,
            ),
          ),
          SizedBox(height: dimen_8.h),
          Text(
            viewModel.error ?? 'Unknown error occurred',
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.color.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: dimen_24.h),
          ElevatedButton(
            onPressed: () {
              viewModel.clearError();
              viewModel.refresh(widget.userId);
            },
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.chat_bubble_outline,
            size: dimen_64.sp,
            color: context.color.onSurfaceVariant,
          ),
          SizedBox(height: dimen_16.h),
          Text(
            'No messages yet',
            style: context.textTheme.titleMedium?.copyWith(
              color: context.color.onSurface,
            ),
          ),
          SizedBox(height: dimen_8.h),
          Text(
            'Your conversations will appear here when you have active bookings.',
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.color.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildRoomsList(BuildContext context, List<Room> rooms) {
    return RefreshIndicator(
      onRefresh: () async {
        viewModel.refresh(widget.userId);
      },
      child: ListView.builder(
        padding: EdgeInsets.symmetric(vertical: dimen_8.h),
        itemCount: rooms.length,
        itemBuilder: (context, index) {
          final room = rooms[index];
          return _buildRoomItem(context, room);
        },
      ),
    );
  }

  Widget _buildRoomItem(BuildContext context, Room room) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: dimen_16.w, vertical: dimen_4.h),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            MessagingNavigationHelper.navigateToChatRoom(
              context,
              roomId: room.id,
              currentUserId: widget.userId,
            );
          },
          borderRadius: BorderRadius.circular(dimen_12.r),
          child: Container(
            padding: EdgeInsets.all(dimen_16.w),
            decoration: BoxDecoration(
              color: context.color.surface,
              borderRadius: BorderRadius.circular(dimen_12.r),
              border: Border.all(
                color: context.color.outline.withAlpha(51), // 20% opacity
                width: 1,
              ),
            ),
            child: Row(
              children: [
                // Avatar
                CircleAvatar(
                  radius: dimen_24.r,
                  backgroundColor: context.color.primary,
                  child: Text(
                    room.name?.isNotEmpty == true
                        ? room.name![0].toUpperCase()
                        : 'B',
                    style: context.textTheme.titleMedium?.copyWith(
                      color: context.color.onPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(width: dimen_12.w),
                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Room name and time
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              room.name ?? 'Booking Chat',
                              style: context.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: context.color.onSurface,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (room.lastMessageAt != null)
                            Text(
                              _formatTime(room.lastMessageAt!),
                              style: context.textTheme.bodySmall?.copyWith(
                                color: context.color.onSurfaceVariant,
                              ),
                            ),
                        ],
                      ),
                      SizedBox(height: dimen_4.h),
                      // Last message
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              room.lastMessage ?? 'No messages yet',
                              style: context.textTheme.bodyMedium?.copyWith(
                                color: context.color.onSurfaceVariant,
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          ),
                          // Unread indicator (if any)
                          if (room.messageSeq != null)
                            Container(
                              margin: EdgeInsets.only(left: dimen_8.w),
                              padding: EdgeInsets.symmetric(
                                horizontal: dimen_6.w,
                                vertical: dimen_2.h,
                              ),
                              decoration: BoxDecoration(
                                color: context.color.primary,
                                borderRadius: BorderRadius.circular(dimen_10.r),
                              ),
                              child: Text(
                                '1', // TODO: Calculate actual unread count
                                style: context.textTheme.bodySmall?.copyWith(
                                  color: context.color.onPrimary,
                                  fontSize: dimen_10.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${difference.inDays}d';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m';
    } else {
      return 'now';
    }
  }
}
