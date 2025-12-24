  
import 'package:music_near_me/app/domain/model/messaging/room.dart';
import 'package:music_near_me/app/domain/repository/messaging_repository.dart';
import 'package:music_near_me/app/utlis/log.dart';


class GetMyRoomsUseCase {
  final MessagingRepository _repository;

  GetMyRoomsUseCase(this._repository);

  Stream<List<Room>> call(String userId) {
    try {
      Log.info('Getting rooms for user: $userId');
      return _repository.watchMyRooms(userId);
    } catch (e) {
      Log.error('Failed to get rooms: $e');
      rethrow;
    }
  }
}
