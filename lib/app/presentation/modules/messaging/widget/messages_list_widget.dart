import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:music_near_me/app/domain/model/messaging/message.dart';
import 'package:music_near_me/app/presentation/modules/messaging/view_model/chat_room_view_model.dart';
import 'package:music_near_me/app/presentation/modules/messaging/widget/message_bubble_widget.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';

class MessagesListWidget extends StatelessWidget {
  final List<Message> messages;
  final ChatRoomViewModel viewModel;
  final ScrollController scrollController;

  const MessagesListWidget({
    super.key,
    required this.messages,
    required this.viewModel,
    required this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    if (messages.isEmpty) {
      return _buildEmptyState(context);
    }

    return ListView.builder(
      controller: scrollController,
      reverse: true,
      // This makes the list start from bottom
      padding: EdgeInsets.only(
        left: dimen_16.w,
        right: dimen_16.w,
        top: dimen_24.h,
        bottom: dimen_8.h,
      ),
      physics: const ClampingScrollPhysics(),
      // Better performance than BouncingScrollPhysics
      cacheExtent: 500,
      // Cache more items for smooth scrolling
      itemCount: messages.length,
      itemBuilder: (context, index) {
        // Reverse index since we're using reverse: true
        final reversedIndex = messages.length - 1 - index;
        final message = messages[reversedIndex];
        final previousMessage = reversedIndex > 0
            ? messages[reversedIndex - 1]
            : null;
        final nextMessage = reversedIndex < messages.length - 1
            ? messages[reversedIndex + 1]
            : null;

        return MessageBubbleWidget(
          message: message,
          previousMessage: previousMessage,
          nextMessage: nextMessage,
          isMyMessage: viewModel.isMyMessage(message),
          senderName: viewModel.getSenderName(message),
          isLastMessage: viewModel.isLastMessage(message),
          messageStatus: viewModel.getMessageStatus(message),
          formattedTime: _formatMessageTime(message.createdAt),
        );
      },
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(dimen_20.w),
            decoration: BoxDecoration(
              color: context.color.primaryContainer.withAlpha(51),
              // 20% opacity
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.chat_bubble_outline_rounded,
              size: dimen_48.sp,
              color: context.color.primary,
            ),
          ),
          SizedBox(height: dimen_24.h),
          Text(
            'No messages yet',
            style: context.textTheme.titleLarge?.copyWith(
              color: context.color.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: dimen_8.h),
          Text(
            'Start the conversation by sending a message!',
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.color.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  String _formatMessageTime(DateTime? dateTime) {
    if (dateTime == null) return '';

    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${dateTime.day}/${dateTime.month}';
    } else {
      return '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
    }
  }
}
