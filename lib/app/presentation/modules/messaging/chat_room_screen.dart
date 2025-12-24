import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/core/constants/app_constants.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:music_near_me/app/presentation/shared/widget/custom_app_bar.dart';
import 'package:music_near_me/app/presentation/shared/widget/loader.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/utlis/log.dart';
import 'package:music_near_me/app/presentation/modules/messaging/view_model/chat_room_view_model.dart';
import 'package:music_near_me/app/presentation/modules/messaging/widget/messages_list_widget.dart';
import 'package:music_near_me/app/presentation/modules/messaging/widget/message_input_widget.dart';
import 'package:music_near_me/app/presentation/modules/messaging/widget/typing_indicator_widget.dart';

class ChatRoomScreen extends StatefulWidget {
  final String roomId;
  final String currentUserId;

  const ChatRoomScreen({
    super.key,
    required this.roomId,
    required this.currentUserId,
  });

  @override
  State<ChatRoomScreen> createState() => _ChatRoomScreenState();
}

class _ChatRoomScreenState extends ScreenState<ChatRoomScreen>
    with TickerProviderStateMixin {
  late final ChatRoomViewModel viewModel = factoryViewModel(
    () => ChatRoomViewModel(),
  );
  late final TextEditingController _messageController = TextEditingController();
  late final ScrollController _scrollController = ScrollController();
  late final AnimationController _fabAnimationController;

  bool _showScrollToBottomFab = false;

  @override
  void initState() {
    super.initState();

    // Initialize animation controller for FAB
    _fabAnimationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    // Setup scroll controller listener
    _scrollController.addListener(_onScrollChanged);

    viewModel.initialize(
      roomId: widget.roomId,
      currentUserId: widget.currentUserId,
    );

    // Initial scroll to bottom when the screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        Future.delayed(const Duration(milliseconds: 500), () {
          if (mounted) {
            _scrollToBottom(animate: false);
          }
        });
      }
    });

    Log.debug('ChatRoomScreen initState');
  }

  @override
  void initializeListener() {
    super.initializeListener();
    // Listen to message state changes to auto-scroll
    viewModel.messagesState.addListener(_onMessagesChanged);
  }

  @override
  void removeListener() {
    super.removeListener();
    viewModel.messagesState.removeListener(_onMessagesChanged);
  }

  void _onMessagesChanged() {
    // Auto-scroll to bottom when new messages arrive
    if (mounted && _scrollController.hasClients) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !_showScrollToBottomFab) {
          _scrollToBottom(animate: false);
        }
      });
    }
  }

  void _onScrollChanged() {
    if (!_scrollController.hasClients) return;

    // Since we're using reverse: true, position 0 is at the bottom (newest messages)
    final isAtBottom = _scrollController.position.pixels <= 50;

    // Only update state if the FAB visibility needs to change
    if (_showScrollToBottomFab == isAtBottom) {
      setState(() {
        _showScrollToBottomFab = !isAtBottom;
      });

      // Simple show/hide animation
      if (_showScrollToBottomFab) {
        _fabAnimationController.forward();
      } else {
        _fabAnimationController.reverse();
      }
    }
  }

  void _scrollToBottom({bool animate = true}) {
    if (_scrollController.hasClients) {
      // Since we're using reverse: true, position 0 is at the bottom
      if (animate) {
        _scrollController.animateTo(
          0.0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      } else {
        _scrollController.jumpTo(0.0);
      }
    }
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    _fabAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.surface,
      appBar: CustomAppBar(
        backgroundColor: context.color.surface,
        title: viewModel.roomTitle,
        showBackButton: true,
        centerTitle: true,
        elevation: 0,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: dimen_16.w),
            child: PopupMenuButton<String>(
              icon: Container(
                width: dimen_40.r,
                height: dimen_40.r,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      context.color.primary.withValues(alpha: 0.1),
                      context.color.primary.withValues(alpha: 0.05),
                    ],
                  ),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: context.color.primary.withValues(alpha: 0.2),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: context.color.primary.withValues(alpha: 0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.more_vert,
                  size: dimen_20.r,
                  color: context.color.primary,
                ),
              ),
              onSelected: _handleMenuSelection,
              itemBuilder: (BuildContext context) => [
                PopupMenuItem<String>(
                  value: 'support',
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: dimen_8.h),
                    child: Row(
                      children: [
                        Container(
                          width: dimen_32.r,
                          height: dimen_32.r,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                context.color.primary.withValues(alpha: 0.1),
                                context.color.primary.withValues(alpha: 0.05),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Icon(
                            Icons.support_agent,
                            size: dimen_16.r,
                            color: context.color.primary,
                          ),
                        ),
                        SizedBox(width: dimen_12.w),
                        Text(
                          'Support',
                          style: context.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: context.color.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                PopupMenuItem<String>(
                  value: 'report',
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: dimen_8.h),
                    child: Row(
                      children: [
                        Container(
                          width: dimen_32.r,
                          height: dimen_32.r,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Colors.red.withValues(alpha: 0.1),
                                Colors.red.withValues(alpha: 0.05),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Icon(
                            Icons.report,
                            size: dimen_16.r,
                            color: Colors.red.shade600,
                          ),
                        ),
                        SizedBox(width: dimen_12.w),
                        Text(
                          'Report',
                          style: context.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: Colors.red.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: MultiStateBuilder(
        states: [
          viewModel.messagesState,
          viewModel.roomState,
          viewModel.membersState,
          viewModel.isOtherTypingState,
          viewModel.isLoadingState,
          viewModel.errorState,
          viewModel.messageInputState,
          viewModel.lastMessageStatusState,
        ],
        builder: (context, values, __) {
          final isLoading = values[4] as bool;
          final error = values[5] as String?;

          if (isLoading) {
            return const Center(child: Loader(size: dimen_56));
          }

          if (error != null) {
            return _buildErrorState(context);
          }

          final isOtherTyping = values[3] as bool;

          return Stack(
            children: [
              Column(
                children: [
                  // Messages list
                  Expanded(
                    child: MessagesListWidget(
                      messages: viewModel.messages,
                      viewModel: viewModel,
                      scrollController: _scrollController,
                    ),
                  ),
                  // Typing indicator with animation
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child:
                        isOtherTyping
                            ? TypingIndicatorWidget(
                              userName: viewModel.otherUserName,
                            )
                            : const SizedBox.shrink(),
                  ),
                  // Message input
                  MessageInputWidget(
                    messageController: _messageController,
                    messageInputState: viewModel.messageInputState,
                    onSendMessage: _sendMessage,
                    onMessageChanged: viewModel.updateMessageInput,
                  ),
                ],
              ),
              // Floating Action Button positioned above input area
              if (_showScrollToBottomFab)
                Positioned(
                  right: dimen_16.w,
                  bottom: dimen_120.h, // Position well above the input area
                  child: AnimatedBuilder(
                    animation: _fabAnimationController,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: _fabAnimationController.value,
                        child: Container(
                          width: dimen_48.r,
                          height: dimen_48.r,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                context.color.primary,
                                context.color.primary.withValues(alpha: 0.8),
                              ],
                            ),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: context.color.primary.withValues(alpha: 0.3),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(24.r),
                              onTap: () => _scrollToBottom(),
                              child: Icon(
                                Icons.keyboard_arrow_down,
                                color: Colors.white,
                                size: dimen_24.r,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildErrorState(BuildContext context) {
    return Center(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: dimen_32.w),
        padding: EdgeInsets.all(dimen_32.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: context.color.error.withValues(alpha: 0.2),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: context.color.error.withValues(alpha: 0.1),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Error icon with gradient background
            Container(
              width: dimen_80.r,
              height: dimen_80.r,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    context.color.error.withValues(alpha: 0.1),
                    context.color.error.withValues(alpha: 0.05),
                  ],
                ),
                shape: BoxShape.circle,
                border: Border.all(
                  color: context.color.error.withValues(alpha: 0.2),
                  width: 1,
                ),
              ),
              child: Icon(
                Icons.error_outline,
                size: dimen_40.r,
                color: context.color.error,
              ),
            ),
            SizedBox(height: dimen_24.h),
            
            // Error title
            Text(
              'Failed to load chat',
              style: context.textTheme.titleLarge?.copyWith(
                color: context.color.error,
                fontWeight: FontWeight.w700,
                fontSize: 20.sp,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: dimen_12.h),
            
            // Error description
            Text(
              viewModel.error ?? 'Unknown error occurred',
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.color.onSurfaceVariant,
                fontSize: 14.sp,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: dimen_32.h),
            
            // Retry button with enhanced styling
            Container(
              width: double.infinity,
              height: dimen_48.h,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    context.color.primary,
                    context.color.primary.withValues(alpha: 0.8),
                  ],
                ),
                borderRadius: BorderRadius.circular(12.r),
                boxShadow: [
                  BoxShadow(
                    color: context.color.primary.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(12.r),
                  onTap: () {
                    viewModel.clearError();
                  },
                  child: Center(
                    child: Text(
                      'Retry',
                      style: context.textTheme.titleMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 16.sp,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isNotEmpty) {
      viewModel.sendMessage();
      _messageController.clear();

      // Scroll to bottom after sending message
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollToBottom(animate: true);
      });
    }
  }

  void _handleMenuSelection(String value) {
    switch (value) {
      case 'support':
        _openSupport();
        break;
      case 'report':
        _openReport();
        break;
    }
  }

  void _openSupport() {
    _launchEmail(
      email: AppConstants.supportEmail,
      subject: 'Chat Support Request',
      body: 'Hello ParkSight Support Team,\n\nI need help with the chat feature.\n\nRoom ID: ${widget.roomId}\n\nPlease describe your issue here:\n\n',
    );
  }

  void _openReport() {
    _launchEmail(
      email: AppConstants.supportEmail,
      subject: 'Chat Report',
      body: 'Hello ParkSight Support Team,\n\nI would like to report an issue with this chat.\n\nRoom ID: ${widget.roomId}\n\nPlease describe the issue here:\n\n',
    );
  }

  void _launchEmail({
    required String email,
    String? subject,
    String? body,
  }) async {
    try {
      final emailUri = Uri(
        scheme: 'mailto',
        path: email,
        query: _encodeQueryParameters({
          if (subject != null) 'subject': subject,
          if (body != null) 'body': body,
        }),
      );
      
      await launchUrl(emailUri, mode: LaunchMode.externalApplication);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not open email app. Please check if you have an email app installed.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  String? _encodeQueryParameters(Map<String, String> params) {
    return params.entries
        .map((MapEntry<String, String> e) =>
            '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}',)
        .join('&');
  }
}
