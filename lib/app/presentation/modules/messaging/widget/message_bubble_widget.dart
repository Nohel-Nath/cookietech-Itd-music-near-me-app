import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
  
import 'package:music_near_me/app/domain/model/messaging/message.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';

class MessageBubbleWidget extends StatelessWidget {
  final Message message;
  final Message? previousMessage;
  final Message? nextMessage;
  final bool isMyMessage;
  final String senderName;
  final bool isLastMessage;
  final MsgStatus messageStatus;
  final String formattedTime;

  const MessageBubbleWidget({
    super.key,
    required this.message,
    this.previousMessage,
    this.nextMessage,
    required this.isMyMessage,
    required this.senderName,
    required this.isLastMessage,
    required this.messageStatus,
    required this.formattedTime,
  });

  @override
  Widget build(BuildContext context) {
    // Message grouping logic
    final isPreviousFromSameSender = previousMessage?.senderId == message.senderId;
    final isNextFromSameSender = nextMessage?.senderId == message.senderId;
    final showAvatar = !isNextFromSameSender;
    final showSenderName = !isPreviousFromSameSender && !isMyMessage;
    
    // Dynamic margins for message grouping
    final topMargin = isPreviousFromSameSender ? dimen_2.h : dimen_8.h;
    final bottomMargin = isNextFromSameSender ? dimen_2.h : dimen_8.h;

    return Container(
      margin: EdgeInsets.only(top: topMargin, bottom: bottomMargin),
      child: Row(
        mainAxisAlignment: isMyMessage 
            ? MainAxisAlignment.end 
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isMyMessage) ...[
            // Other user's avatar (only show for last message in group)
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: dimen_32.w,
              height: dimen_32.w,
              child: showAvatar 
                  ? CircleAvatar(
                      radius: dimen_16.r,
                      backgroundColor: context.color.primary,
                      child: Text(
                        senderName.isNotEmpty ? senderName[0].toUpperCase() : 'U',
                        style: context.textTheme.bodySmall?.copyWith(
                          color: context.color.onPrimary,
                          fontWeight: FontWeight.bold,
                          fontSize: dimen_12.sp,
                        ),
                      ),
                    )
                  : null,
            ),
            SizedBox(width: dimen_8.w),
          ],
          // Message bubble
          Flexible(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.75,
              ),
              padding: EdgeInsets.symmetric(
                horizontal: dimen_16.w,
                vertical: dimen_12.h,
              ),
              decoration: BoxDecoration(
                color: isMyMessage 
                    ? context.color.primary
                    : context.color.surfaceContainerHighest,
                borderRadius: _getBorderRadius(isPreviousFromSameSender, isNextFromSameSender),
                boxShadow: [
                  BoxShadow(
                    color: context.color.shadow.withAlpha(25), // 10% opacity
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (showSenderName) ...[
                    Text(
                      senderName,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: context.color.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: dimen_10.sp,
                      ),
                    ),
                    SizedBox(height: dimen_4.h),
                  ],
                  Text(
                    message.text,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: isMyMessage 
                          ? context.color.onPrimary
                          : context.color.onSurface,
                      fontSize: dimen_14.sp,
                      height: 1.4,
                    ),
                  ),
                  SizedBox(height: dimen_6.h),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        formattedTime,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: isMyMessage 
                              ? context.color.onPrimary.withAlpha(178) // 70% opacity
                              : context.color.onSurfaceVariant,
                          fontSize: dimen_10.sp,
                        ),
                      ),
                      if (isMyMessage && isLastMessage) ...[
                        SizedBox(width: dimen_6.w),
                        _buildMessageStatusIcon(context, messageStatus),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (isMyMessage) ...[
            SizedBox(width: dimen_8.w),
            // My avatar (only show for last message in group)
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: dimen_32.w,
              height: dimen_32.w,
              child: showAvatar 
                  ? CircleAvatar(
                      radius: dimen_16.r,
                      backgroundColor: context.color.secondary,
                      child: Text(
                        senderName.isNotEmpty 
                            ? senderName[0].toUpperCase() 
                            : 'M',
                        style: context.textTheme.bodySmall?.copyWith(
                          color: context.color.onSecondary,
                          fontWeight: FontWeight.bold,
                          fontSize: dimen_12.sp,
                        ),
                      ),
                    )
                  : null,
            ),
          ],
        ],
      ),
    );
  }

  BorderRadius _getBorderRadius(bool isPreviousFromSameSender, bool isNextFromSameSender) {
    if (isMyMessage) {
      return BorderRadius.only(
        topLeft: Radius.circular(dimen_18.r),
        topRight: Radius.circular(isPreviousFromSameSender ? dimen_8.r : dimen_18.r),
        bottomLeft: Radius.circular(dimen_18.r),
        bottomRight: Radius.circular(isNextFromSameSender ? dimen_8.r : dimen_18.r),
      );
    } else {
      return BorderRadius.only(
        topLeft: Radius.circular(isPreviousFromSameSender ? dimen_8.r : dimen_18.r),
        topRight: Radius.circular(dimen_18.r),
        bottomLeft: Radius.circular(isNextFromSameSender ? dimen_8.r : dimen_18.r),
        bottomRight: Radius.circular(dimen_18.r),
      );
    }
  }

  Widget _buildMessageStatusIcon(BuildContext context, MsgStatus status) {
    IconData icon;
    Color color;

    switch (status) {
      case MsgStatus.sent:
        icon = Icons.check;
        color = Colors.grey;
        break;
      case MsgStatus.delivered:
        icon = Icons.done_all;
        color = Colors.grey;
        break;
      case MsgStatus.seen:
        icon = Icons.done_all;
        color = Colors.blue; // Blue color for seen status like WhatsApp
        break;
    }

    return Icon(
      icon,
      size: dimen_12.sp,
      color: color,
    );
  }
}
