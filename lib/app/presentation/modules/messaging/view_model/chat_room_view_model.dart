import 'dart:async';
  
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/messaging/message.dart';
import 'package:music_near_me/app/domain/model/messaging/member.dart';
import 'package:music_near_me/app/domain/model/messaging/room.dart';
import 'package:music_near_me/app/domain/repository/messaging_repository.dart';

import 'package:music_near_me/app/domain/use_case/messaging/send_message_use_case.dart';
import 'package:music_near_me/app/utlis/log.dart';

class ChatRoomViewModel extends ViewModel {
  late final MessagingRepository _messagingRepository = inject();
  late final SendMessageUseCase _sendMessageUseCase = inject();

  // Current room and user info
  String? _roomId;
  String? _currentUserId;

  // Messages state
  late final MutableState<List<Message>> _messagesState =
      createMutableState<List<Message>>(initialValue: <Message>[]);

  DataState<List<Message>> get messagesState => _messagesState;

  // Room state
  late final MutableState<Room?> _roomState = createMutableState<Room?>(
    initialValue: null,
  );

  DataState<Room?> get roomState => _roomState;

  // All members state
  late final MutableState<List<Member>> _membersState =
      createMutableState<List<Member>>(initialValue: <Member>[]);

  DataState<List<Member>> get membersState => _membersState;

  // Last message status state for optimization
  late final MutableState<MsgStatus?> _lastMessageStatusState =
      createMutableState<MsgStatus?>(initialValue: null);

  DataState<MsgStatus?> get lastMessageStatusState => _lastMessageStatusState;

  // Typing state
  late final MutableState<bool> _isOtherTypingState = createMutableState<bool>(
    initialValue: false,
  );

  DataState<bool> get isOtherTypingState => _isOtherTypingState;

  // Loading state
  late final MutableState<bool> _isLoadingState = createMutableState<bool>(
    initialValue: false,
  );

  DataState<bool> get isLoadingState => _isLoadingState;

  // Error state
  late final MutableState<String?> _errorState = createMutableState<String?>(
    initialValue: null,
  );

  DataState<String?> get errorState => _errorState;

  // Message input state
  late final MutableState<String> _messageInputState =
      createMutableState<String>(initialValue: '');

  DataState<String> get messageInputState => _messageInputState;

  // Stream subscriptions
  StreamSubscription<List<Message>>? _messagesSubscription;
  StreamSubscription<Room>? _roomSubscription;
  StreamSubscription<bool>? _typingSubscription;
  StreamSubscription<List<Member>>? _membersSubscription;
  Timer? _typingTimer;

  // Getters
  List<Message> get messages => _messagesState.value;

  Room? get room => _roomState.value;

  List<Member> get members => _membersState.value;

  bool get isOtherTyping => _isOtherTypingState.value;

  bool get isLoading => _isLoadingState.value;

  String? get error => _errorState.value;

  String get messageInput => _messageInputState.value;

  MsgStatus? get lastMessageStatus => _lastMessageStatusState.value;

  // Computed properties
  String get roomTitle {
    if (room?.name != null && room!.name!.isNotEmpty) {
      return room!.name!;
    }

    // For direct messages, show other user's name
    if (room?.type == 'direct') {
      final otherMember = getOtherMember();
      if (otherMember?.name != null && otherMember!.name.isNotEmpty) {
        return otherMember.name;
      }
      return 'Direct Message';
    }

    return 'Chat';
  }

  String get currentUserName {
    final currentMember = getCurrentMember();
    return currentMember?.name ?? 'Me';
  }

  String get otherUserName {
    final otherMember = getOtherMember();
    return otherMember?.name ?? 'User';
  }

  Member? getCurrentMember() {
    if (_currentUserId == null) return null;
    try {
      return members.firstWhere((member) => member.uid == _currentUserId);
    } catch (e) {
      // Members not loaded yet or current member not found
      return null;
    }
  }

  Member? getOtherMember() {
    if (_currentUserId == null) return null;
    try {
      return members.firstWhere((member) => member.uid != _currentUserId);
    } catch (e) {
      return null;
    }
  }

  /// Initialize the chat room
  void initialize({required String roomId, required String currentUserId}) {
    Log.info('Initializing chat room: $roomId');

    _roomId = roomId;
    _currentUserId = currentUserId;

    _isLoadingState.value = true;
    _errorState.value = null;

    _setupStreams();
  }

  /// Setup all the streams for real-time updates
  void _setupStreams() {
    if (_roomId == null || _currentUserId == null) {
      return;
    }

    // Watch room
    _roomSubscription = _messagingRepository
        .watchRoom(_roomId!)
        .listen(
          (room) {
            _roomState.value = room;
            _isLoadingState.value = false;
          },
          onError: (Object error) {
            _errorState.value = error.toString();
            _isLoadingState.value = false;
            Log.error('Failed to watch room: $error');
          },
        );

    // Watch messages
    _messagesSubscription = _messagingRepository
        .watchMessages(_roomId!)
        .listen(
          (messages) {
            final previousCount = _messagesState.value.length;
            _messagesState.value = messages;
            _sendAcknowledgment();
            _updateLastMessageStatus();

            // Trigger scroll to bottom when new messages arrive
            if (messages.length > previousCount) {
              Log.info('New messages received, triggering scroll');
            }
          },
          onError: (Object error) {
            _errorState.value = error.toString();
            Log.error('Failed to watch messages: $error');
          },
        );

    // Load members initially and setup member watching
    _setupMemberWatcher();

    // Watch typing status for other members
    _setupTypingWatcher();

    // Send initial acknowledgment
    _sendAcknowledgment();
  }

  /// Send a message
  Future<void> sendMessage() async {
    if (_messageInputState.value.trim().isEmpty ||
        _roomId == null ||
        _currentUserId == null) {
      return;
    }

    final messageText = _messageInputState.value.trim();
    _messageInputState.value = ''; // Clear input immediately

    try {
      await _sendMessageUseCase.call(
        roomId: _roomId!,
        text: messageText,
        senderId: _currentUserId!,
      );
      Log.info('Message sent successfully');
    } catch (e) {
      _errorState.value = e.toString();
      Log.error('Failed to send message: $e');
    }
  }

  /// Update message input
  void updateMessageInput(String text) {
    _messageInputState.value = text;
    _handleTyping();
  }

  /// Handle typing indicator
  void _handleTyping() {
    if (_roomId == null || _currentUserId == null) return;

    // Set typing to true (fire-and-forget for better performance)
    _messagingRepository
        .setTyping(_roomId!, meUid: _currentUserId!, typing: true)
        .catchError((Object error) {
          Log.error('Failed to set typing status: $error');
        });

    // Cancel previous timer
    _typingTimer?.cancel();

    // Set timer to stop typing after 2 seconds of inactivity
    _typingTimer = Timer(const Duration(seconds: 2), () {
      _messagingRepository
          .setTyping(_roomId!, meUid: _currentUserId!, typing: false)
          .catchError((Object error) {
            Log.error('Failed to clear typing status: $error');
          });
    });
  }

  /// Send acknowledgment for delivered and read status
  void _sendAcknowledgment() {
    if (_roomId == null || _currentUserId == null || messages.isEmpty) return;

    final newestMessage =
        messages.last; // Messages are ordered by createdAt asc
    if (newestMessage.createdAt != null) {
      // Use fire-and-forget for better performance - no need to await these operations
      _messagingRepository
          .ackDelivered(
            _roomId!,
            upToCreatedAt: newestMessage.createdAt,
            upToSeq: newestMessage.seq,
            meUid: _currentUserId!,
          )
          .catchError((Object error) {
            Log.error('Failed to acknowledge delivered: $error');
          });

      _messagingRepository
          .markRead(
            _roomId!,
            upToCreatedAt: newestMessage.createdAt,
            upToSeq: newestMessage.seq,
            meUid: _currentUserId!,
          )
          .catchError((Object error) {
            Log.error('Failed to mark as read: $error');
          });

      Log.debug('Acknowledgment sent for message: ${newestMessage.id}');
    }
  }

  /// Get message status for a message
  MsgStatus getMessageStatus(Message message) {
    // Only show status for sender's last message
    if (!isMyMessage(message) || !isLastMessage(message)) {
      return MsgStatus.sent; // Return default status for non-last messages
    }

    return _lastMessageStatusState.value ?? MsgStatus.sent;
  }

  /// Update the status of the last message
  void _updateLastMessageStatus() {
    if (_roomId == null || _currentUserId == null || messages.isEmpty) {
      _lastMessageStatusState.value = null;
      return;
    }

    final lastMessage = _getMyLastMessage();
    if (lastMessage == null) {
      _lastMessageStatusState.value = null;
      return;
    }

    final status = _computeLastMessageStatus(lastMessage);
    _lastMessageStatusState.value = status;
  }

  /// Compute status for the last message by checking all other members
  MsgStatus _computeLastMessageStatus(Message message) {
    if (message.createdAt == null) return MsgStatus.sent;

    final otherMembers = members.where((m) => m.uid != _currentUserId).toList();
    if (otherMembers.isEmpty) return MsgStatus.sent;

    bool allDelivered = true;
    bool allSeen = true;

    for (final member in otherMembers) {
      // Check delivered status
      bool delivered = false;
      if (message.createdAt != null && member.lastDeliveredAt != null) {
        delivered = !message.createdAt!.isAfter(member.lastDeliveredAt!);
      }
      if (message.seq != null && member.lastDeliveredSeq != null) {
        delivered = delivered || (message.seq! <= member.lastDeliveredSeq!);
      }
      if (!delivered) allDelivered = false;

      // Check seen status
      bool seen = false;
      if (message.createdAt != null && member.lastReadAt != null) {
        seen = !message.createdAt!.isAfter(member.lastReadAt!);
      }
      if (message.seq != null && member.lastReadSeq != null) {
        seen = seen || (message.seq! <= member.lastReadSeq!);
      }
      if (!seen) allSeen = false;
    }

    if (allSeen) return MsgStatus.seen;
    if (allDelivered) return MsgStatus.delivered;
    return MsgStatus.sent;
  }

  /// Get my last message
  Message? _getMyLastMessage() {
    for (int i = messages.length - 1; i >= 0; i--) {
      final message = messages[i];
      if (message.senderId == _currentUserId) {
        return message;
      }
    }
    return null;
  }

  /// Check if the message is the last message from the current user
  bool isLastMessage(Message message) {
    final lastMessage = _getMyLastMessage();
    return lastMessage?.id == message.id;
  }

  /// Get sender name for a message
  String getSenderName(Message message) {
    if (message.senderId == _currentUserId) {
      final currentMember = getCurrentMember();
      return currentMember?.name ?? 'Me';
    }

    try {
      final senderMember = members.firstWhere(
        (member) => member.uid == message.senderId,
      );
      return senderMember.name;
    } catch (e) {
      // Member not found in the list yet
      return 'User';
    }
  }

  /// Check if message is from current user
  bool isMyMessage(Message message) {
    return message.senderId == _currentUserId;
  }

  /// Clear error state
  void clearError() {
    _errorState.value = null;
  }

  /// Setup member watcher for real-time updates
  void _setupMemberWatcher() {
    if (_roomId == null) return;

    // Watch all members in the room
    _membersSubscription = _messagingRepository
        .watchRoomMembers(_roomId!)
        .listen(
          (members) {
            _membersState.value = members;
            _setupTypingWatcher();
            _updateLastMessageStatus(); // Update status when member data changes
          },
          onError: (Object error) {
            Log.error('Failed to watch room members: $error');
          },
        );
  }

  /// Setup typing watcher for other members
  void _setupTypingWatcher() {
    // Cancel previous subscription
    _typingSubscription?.cancel();

    if (_roomId == null || _currentUserId == null) return;

    // Watch typing for all other members
    final otherMembers = members.where((m) => m.uid != _currentUserId).toList();
    if (otherMembers.isNotEmpty) {
      // For now, watch the first other member's typing
      // In a group chat, you might want to show typing from multiple members
      final otherMember = otherMembers.first;
      _typingSubscription = _messagingRepository
          .watchTyping(_roomId!, otherMember.uid)
          .listen(
            (isTyping) {
              _isOtherTypingState.value = isTyping;
            },
            onError: (Object error) {
              Log.error('Failed to watch typing status: $error');
            },
          );
    }
  }

  @override
  void dispose() {
    _messagesSubscription?.cancel();
    _roomSubscription?.cancel();
    _typingSubscription?.cancel();
    _membersSubscription?.cancel();
    _typingTimer?.cancel();
    super.dispose();
  }
}
