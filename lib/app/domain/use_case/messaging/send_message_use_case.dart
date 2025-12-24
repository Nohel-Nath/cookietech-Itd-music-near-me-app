
import 'package:music_near_me/app/domain/repository/messaging_repository.dart';
import 'package:music_near_me/app/utlis/log.dart';


class SendMessageUseCase {
  final MessagingRepository _repository;

  SendMessageUseCase(this._repository);

  Future<void> call({
    required String roomId,
    required String text,
    required String senderId,
  }) async {
    try {
      Log.info('Sending message to room: $roomId');
      await _repository.sendText(roomId, text, meUid: senderId);
      Log.info('Message sent successfully');
    } catch (e) {
      Log.error('Failed to send message: $e');
      rethrow;
    }
  }
}
