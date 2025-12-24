  
import 'package:music_near_me/app/domain/repository/messaging_repository.dart';
import 'package:music_near_me/app/utlis/log.dart';

class CreateRoomUseCase {
  final MessagingRepository _repository;

  CreateRoomUseCase(this._repository);

  Future<void> call({
    required String roomId,
    required String createdBy,
    required String hostId,
    required String driverId,
    required String hostName,
    required String driverName,
    String? name,
  }) async {
    try {
      Log.info('Creating room: $roomId');
      
      // Create the room
      await _repository.createRoom(roomId, createdBy, name: name);
      
      // Add both members
      await _repository.addMember(roomId, hostId, 'member',hostName);
      await _repository.addMember(roomId, driverId, 'member',driverName);
      
      Log.info('Room created successfully with members: $roomId');
    } catch (e) {
      Log.error('Failed to create room: $e');
      rethrow;
    }
  }
}
