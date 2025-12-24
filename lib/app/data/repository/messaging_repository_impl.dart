import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:music_near_me/app/data/datasource/remote/messaging_remote_datasource.dart';
import 'package:music_near_me/app/data/mappers/messaging_response_mapper.dart';
import 'package:music_near_me/app/domain/model/messaging/message.dart';
import 'package:music_near_me/app/domain/model/messaging/member.dart';
import 'package:music_near_me/app/domain/model/messaging/room.dart';
import 'package:music_near_me/app/domain/repository/messaging_repository.dart';


class MessagingRepositoryImpl implements MessagingRepository {
  final MessagingRemoteDataSource _remoteDataSource;

  MessagingRepositoryImpl({required MessagingRemoteDataSource remoteDataSource})
    : _remoteDataSource = remoteDataSource;

  @override
  Stream<List<Room>> watchMyRooms(String myUid) {
    return _remoteDataSource
        .watchMyRooms(myUid)
        .map(
          (roomResponses) =>
              roomResponses.map((response) => response.toDomain()).toList(),
        );
  }

  @override
  Stream<Room> watchRoom(String roomId) {
    return _remoteDataSource
        .watchRoom(roomId)
        .map((roomResponse) => roomResponse.toDomain());
  }

  @override
  Future<Room> getRoom(String roomId) async {
    final roomResponse = await _remoteDataSource.getRoom(roomId);
    return roomResponse.toDomain();
  }

  @override
  Future<void> createRoom(String roomId, String createdBy, {String? name}) =>
      _remoteDataSource.createRoom(roomId, createdBy, name: name);

  @override
  Stream<Member> watchMember(String roomId, String uid) {
    return _remoteDataSource
        .watchMember(roomId, uid)
        .map((memberResponse) => memberResponse.toDomain());
  }

  @override
  Stream<List<Member>> watchRoomMembers(String roomId) {
    return _remoteDataSource
        .watchRoomMembers(roomId)
        .map(
          (memberResponses) =>
              memberResponses.map((response) => response.toDomain()).toList(),
        );
  }

  @override
  Future<List<Member>> listRoomMembers(String roomId) async {
    final memberResponses = await _remoteDataSource.listRoomMembers(roomId);
    return memberResponses.map((response) => response.toDomain()).toList();
  }

  @override
  Future<void> addMember(String roomId, String uid, String role, String name) =>
      _remoteDataSource.addMember(roomId, uid, role, name);

  @override
  Future<void> updateMemberStatus(String roomId, String uid, String status) =>
      _remoteDataSource.updateMemberStatus(roomId, uid, status);

  @override
  Stream<List<Message>> watchMessages(String roomId, {int pageSize = 50}) {
    return _remoteDataSource
        .watchMessages(roomId, pageSize: pageSize)
        .map(
          (messageResponses) =>
              messageResponses.map((response) => response.toDomain()).toList(),
        );
  }

  @override
  Future<List<Message>> loadOlderMessages(
    String roomId, {
    int pageSize = 50,
    DocumentSnapshot? startAfter,
  }) async {
    final messageResponses = await _remoteDataSource.loadOlderMessages(
      roomId,
      pageSize: pageSize,
      startAfter: startAfter,
    );
    return messageResponses.map((response) => response.toDomain()).toList();
  }

  @override
  Future<void> sendText(String roomId, String text, {required String meUid}) =>
      _remoteDataSource.sendText(roomId, text, meUid: meUid);

  @override
  Future<void> ackDelivered(
    String roomId, {
    DateTime? upToCreatedAt,
    int? upToSeq,
    required String meUid,
  }) => _remoteDataSource.ackDelivered(
    roomId,
    upToCreatedAt: upToCreatedAt,
    upToSeq: upToSeq,
    meUid: meUid,
  );

  @override
  Future<void> markRead(
    String roomId, {
    DateTime? upToCreatedAt,
    int? upToSeq,
    required String meUid,
  }) => _remoteDataSource.markRead(
    roomId,
    upToCreatedAt: upToCreatedAt,
    upToSeq: upToSeq,
    meUid: meUid,
  );

  @override
  MsgStatus computeStatus(Message m, Member other) {
    bool delivered = false, seen = false;
    if (m.createdAt != null && other.lastDeliveredAt != null) {
      delivered = !m.createdAt!.isAfter(other.lastDeliveredAt!);
    }
    if (m.createdAt != null && other.lastReadAt != null) {
      seen = !m.createdAt!.isAfter(other.lastReadAt!);
    }
    if (m.seq != null && other.lastDeliveredSeq != null) {
      delivered = delivered || (m.seq! <= other.lastDeliveredSeq!);
    }
    if (m.seq != null && other.lastReadSeq != null) {
      seen = seen || (m.seq! <= other.lastReadSeq!);
    }
    if (seen) return MsgStatus.seen;
    if (delivered) return MsgStatus.delivered;
    return MsgStatus.sent;
  }

  @override
  Future<void> setTyping(
    String roomId, {
    required String meUid,
    required bool typing,
  }) => _remoteDataSource.setTyping(roomId, meUid: meUid, typing: typing);

  @override
  Stream<bool> watchTyping(String roomId, String otherUid) =>
      _remoteDataSource.watchTyping(roomId, otherUid);

  @override
  Future<int> countUnreadSimple(
    String roomId, {
    required DateTime? myLastReadAt,
  }) => _remoteDataSource.countUnreadSimple(roomId, myLastReadAt: myLastReadAt);

  @override
  int unreadFromSeq(Room room, Member me) {
    if (room.messageSeq == null || me.lastReadSeq == null) return 0;
    final d = room.messageSeq! - me.lastReadSeq!;
    return d < 0 ? 0 : d;
  }
}
