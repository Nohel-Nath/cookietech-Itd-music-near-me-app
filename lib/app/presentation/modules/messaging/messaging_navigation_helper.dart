import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import 'package:music_near_me/app/routes/app_routes.dart';

class MessagingNavigationHelper {
  /// Navigate to messaging list screen

  /// Navigate to chat room screen
  static void navigateToChatRoom(
    BuildContext context, {
    required String roomId,
    required String currentUserId,
  }) {
    context.pushNamed(
      AppRoutes.chatRoom.name,
      extra: {'roomId': roomId, 'currentUserId': currentUserId},
    );
  }
}
