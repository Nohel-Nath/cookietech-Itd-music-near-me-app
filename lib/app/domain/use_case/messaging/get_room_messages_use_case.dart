
import 'package:music_near_me/app/domain/model/messaging/message.dart';
import 'package:music_near_me/app/domain/repository/messaging_repository.dart';
import 'package:music_near_me/app/utlis/log.dart';


class GetRoomMessagesUseCase {
  final MessagingRepository _repository;

  GetRoomMessagesUseCase(this._repository);

  Stream<List<Message>> call(String roomId, {int pageSize = 50}) {
    try {
      Log.info('Getting messages for room: $roomId');
      return _repository.watchMessages(roomId, pageSize: pageSize);
    } catch (e) {
      Log.error('Failed to get room messages: $e');
      rethrow;
    }
  }
}
