import 'package:music_near_me/app/domain/repository/messaging_repository.dart';
import 'package:music_near_me/app/utlis/log.dart';

class MarkMessagesReadUseCase {
  final MessagingRepository _repository;

  MarkMessagesReadUseCase(this._repository);

  Future<void> call({
    required String roomId,
    required String userId,
    DateTime? upToCreatedAt,
    int? upToSeq,
  }) async {
    try {
      Log.info('Marking messages as read for user: $userId in room: $roomId');
      await _repository.markRead(
        roomId,
        upToCreatedAt: upToCreatedAt,
        upToSeq: upToSeq,
        meUid: userId,
      );
      Log.info('Messages marked as read successfully');
    } catch (e) {
      Log.error('Failed to mark messages as read: $e');
      rethrow;
    }
  }
}
