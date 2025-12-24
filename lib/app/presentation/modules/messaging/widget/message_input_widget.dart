import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_app_bar.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';


class MessageInputWidget extends StatelessWidget {
  final TextEditingController messageController;
  final DataState<String> messageInputState;
  final VoidCallback onSendMessage;
  final ValueChanged<String> onMessageChanged;

  const MessageInputWidget({
    super.key,
    required this.messageController,
    required this.messageInputState,
    required this.onSendMessage,
    required this.onMessageChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: dimen_16.w,
        vertical: dimen_12.h,
      ),
      decoration: BoxDecoration(
        color: context.color.surface,
        boxShadow: [
          BoxShadow(
            color: context.color.shadow.withAlpha(51), // 20% opacity
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // Message input field
            Expanded(
              child: Container(
                constraints: BoxConstraints(
                  minHeight: dimen_42.h,
                  maxHeight: dimen_120.h,
                ),
                child: TextField(
                  controller: messageController,
                  onChanged: onMessageChanged,
                  decoration: InputDecoration(
                    hintText: 'Type a message...',
                    hintStyle: context.textTheme.bodyMedium?.copyWith(
                      color: context.color.onSurfaceVariant,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(dimen_20.r),
                      borderSide: BorderSide(
                        color: context.color.outline.withAlpha(76), // 30% opacity
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(dimen_20.r),
                      borderSide: BorderSide(
                        color: context.color.outline.withAlpha(76), // 30% opacity
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(dimen_20.r),
                      borderSide: BorderSide(
                        color: context.color.primary,
                        width: 2,
                      ),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: dimen_16.w,
                      vertical: dimen_12.h,
                    ),
                    filled: true,
                    fillColor: context.color.surfaceContainerHighest,
                  ),
                  maxLines: null,
                  minLines: 1,
                  textCapitalization: TextCapitalization.sentences,
                  style: context.textTheme.bodyMedium?.copyWith(
                    fontSize: dimen_14.sp,
                  ),
                ),
              ),
            ),
            SizedBox(width: dimen_12.w),
            // Send button
            StateBuilder<String>(
              state: messageInputState,
              builder: (context, messageInput, _) {
                final canSend = messageInput.trim().isNotEmpty;
                return AnimatedScale(
                  scale: canSend ? 1.0 : 0.8,
                  duration: const Duration(milliseconds: 150),
                  child: CircleIconButton(
                    icon: Icons.send_rounded,
                    size: dimen_42.r,
                    iconSize: dimen_20.r,
                    onPressed: canSend ? onSendMessage : () {},
                    backgroundColor: canSend
                        ? context.color.primary
                        : context.color.surfaceContainerHighest,
                    iconColor: canSend
                        ? context.color.onPrimary
                        : context.color.onSurfaceVariant,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
