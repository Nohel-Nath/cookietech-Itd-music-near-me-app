import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/messaging/message.dart';
import '../model/messaging/member.dart';
import '../model/messaging/room.dart';

abstract class MessagingRepository {
  // Rooms
  Stream<List<Room>> watchMyRooms(String myUid); // via members collection-group
  Stream<Room> watchRoom(String roomId);

  Future<Room> getRoom(String roomId);

  Future<void> createRoom(String roomId, String createdBy, {String? name});

  // Members
  Stream<Member> watchMember(String roomId, String uid);

  Stream<List<Member>> watchRoomMembers(String roomId);

  Future<List<Member>> listRoomMembers(String roomId);

  Future<void> addMember(String roomId, String uid, String role, String name);

  Future<void> updateMemberStatus(String roomId, String uid, String status);

  // Messages
  Stream<List<Message>> watchMessages(String roomId, {int pageSize = 50});

  Future<List<Message>> loadOlderMessages(
    String roomId, {
    int pageSize = 50,
    DocumentSnapshot? startAfter,
  });

  Future<void> sendText(String roomId, String text, {required String meUid});

  // Checkpoints
  Future<void> ackDelivered(
    String roomId, {
    DateTime? upToCreatedAt,
    int? upToSeq,
    required String meUid,
  });

  Future<void> markRead(
    String roomId, {
    DateTime? upToCreatedAt,
    int? upToSeq,
    required String meUid,
  });

  MsgStatus computeStatus(Message m, Member otherMember);

  // Typing
  Future<void> setTyping(
    String roomId, {
    required String meUid,
    required bool typing,
  });

  Stream<bool> watchTyping(String roomId, String otherUid);

  // Unread count
  Future<int> countUnreadSimple(
    String roomId, {
    required DateTime? myLastReadAt,
  });

  int unreadFromSeq(Room room, Member meMember); // O(1) when using seq mode
}
