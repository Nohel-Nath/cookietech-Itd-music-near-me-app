import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:music_near_me/app/data/datasource/remote/model/response/member_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/message_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/room_response.dart';


abstract class MessagingRemoteDataSource {
  // Rooms
  Stream<List<RoomResponse>> watchMyRooms(String myUid);

  Stream<RoomResponse> watchRoom(String roomId);

  Future<RoomResponse> getRoom(String roomId);

  // Members
  Stream<MemberResponse> watchMember(String roomId, String uid);

  Stream<List<MemberResponse>> watchRoomMembers(String roomId);

  Future<List<MemberResponse>> listRoomMembers(String roomId);

  Future<void> addMember(String roomId, String uid, String role, String name);

  Future<void> updateMemberStatus(String roomId, String uid, String status);

  // Messages
  Stream<List<MessageResponse>> watchMessages(
    String roomId, {
    int pageSize = 50,
  });

  Future<List<MessageResponse>> loadOlderMessages(
    String roomId, {
    int pageSize = 50,
    DocumentSnapshot? startAfter,
  });

  Future<void> sendText(String roomId, String text, {required String meUid});

  // Room Management
  Future<void> createRoom(String roomId, String createdBy, {String? name});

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
}
