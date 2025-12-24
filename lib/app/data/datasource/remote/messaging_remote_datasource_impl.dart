import 'package:cloud_firestore/cloud_firestore.dart';
  
import 'package:music_near_me/app/core/services/messaging_service.dart';
import 'package:music_near_me/app/data/datasource/remote/messaging_remote_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/create_room_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/send_message_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/update_member_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/member_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/message_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/room_response.dart';
import 'package:music_near_me/app/utlis/log.dart';



class MessagingRemoteDataSourceImpl implements MessagingRemoteDataSource {
  final FirebaseFirestore _db;

  MessagingRemoteDataSourceImpl({required MessagingService messagingService})
    : _db = messagingService.firestore;

  @override
  Stream<List<RoomResponse>> watchMyRooms(String myUid) {
    final membersCg = _db
        .collectionGroup('members')
        .where(FieldPath.documentId, isEqualTo: myUid)
        .where('status', isEqualTo: 'active');

    return membersCg.snapshots().asyncMap((snap) async {
      final refs = <DocumentReference>[];
      for (final d in snap.docs) {
        // ignore: unnecessary_cast
        final m = d.data() as Map<String, dynamic>;
        if (m['roomId'] != null) {
          refs.add(_db.collection('rooms').doc(m['roomId'] as String));
        } else {
          refs.add(d.reference.parent.parent!);
        }
      }
      if (refs.isEmpty) return <RoomResponse>[];
      final roomDocs = await Future.wait(refs.map((r) => r.get()));
      final rooms =
          roomDocs.where((d) => d.exists).map(RoomResponse.fromDoc).toList();
      rooms.sort(
        (a, b) => (b.lastMessageAt ??
                Timestamp.fromDate(DateTime.fromMillisecondsSinceEpoch(0)))
            .compareTo(
              a.lastMessageAt ??
                  Timestamp.fromDate(DateTime.fromMillisecondsSinceEpoch(0)),
            ),
      );
      return rooms;
    });
  }

  @override
  Stream<RoomResponse> watchRoom(String roomId) => _db
      .collection('rooms')
      .doc(roomId)
      .snapshots()
      .map((d) => RoomResponse.fromDoc(d));

  @override
  Future<RoomResponse> getRoom(String roomId) async =>
      RoomResponse.fromDoc(await _db.collection('rooms').doc(roomId).get());

  @override
  Future<void> createRoom(
    String roomId,
    String createdBy, {
    String? name,
  }) async {
    try {
      final request = CreateRoomRequest(
        type: 'direct',
        createdBy: createdBy,
        name: name,
      );

      await _db.collection('rooms').doc(roomId).set(request.toMap());
      Log.info('Room created successfully: $roomId');
    } catch (e) {
      Log.error('Failed to create room: $e');
      rethrow;
    }
  }

  @override
  Stream<MemberResponse> watchMember(String roomId, String uid) => _db
      .collection('rooms')
      .doc(roomId)
      .collection('members')
      .doc(uid)
      .snapshots()
      .map((d) => MemberResponse.fromDoc(d));

  @override
  Stream<List<MemberResponse>> watchRoomMembers(String roomId) => _db
      .collection('rooms')
      .doc(roomId)
      .collection('members')
      .snapshots()
      .map((qs) => qs.docs.map(MemberResponse.fromDoc).toList());

  @override
  Future<List<MemberResponse>> listRoomMembers(String roomId) async {
    final qs =
        await _db.collection('rooms').doc(roomId).collection('members').get();
    return qs.docs.map(MemberResponse.fromDoc).toList();
  }

  @override
  Future<void> addMember(
    String roomId,
    String uid,
    String role,
    String name,
  ) async {
    try {
      final memberData = {
        'role': role,
        'status': 'active',
        'name': name,
        'joinedAt': FieldValue.serverTimestamp(),
        'roomId': roomId,
      };

      await _db
          .collection('rooms')
          .doc(roomId)
          .collection('members')
          .doc(uid)
          .set(memberData);
      Log.info('Member added successfully: $uid ($name) to room $roomId');
    } catch (e) {
      Log.error('Failed to add member: $e');
      rethrow;
    }
  }

  @override
  Future<void> updateMemberStatus(
    String roomId,
    String uid,
    String status,
  ) async {
    try {
      await _db
          .collection('rooms')
          .doc(roomId)
          .collection('members')
          .doc(uid)
          .update({'status': status});
      Log.info('Member status updated: $uid to $status in room $roomId');
    } catch (e) {
      Log.error('Failed to update member status: $e');
      rethrow;
    }
  }

  Query _msgQ(String roomId) => _db
      .collection('rooms')
      .doc(roomId)
      .collection('messages')
      .orderBy('createdAt', descending: false);

  @override
  Stream<List<MessageResponse>> watchMessages(
    String roomId, {
    int pageSize = 50,
  }) => _msgQ(roomId)
      .limit(pageSize)
      .snapshots()
      .map((qs) => qs.docs.map(MessageResponse.fromDoc).toList());

  @override
  Future<List<MessageResponse>> loadOlderMessages(
    String roomId, {
    int pageSize = 50,
    DocumentSnapshot? startAfter,
  }) async {
    var q = _db
        .collection('rooms')
        .doc(roomId)
        .collection('messages')
        .orderBy('createdAt', descending: true)
        .limit(pageSize);
    if (startAfter != null) q = q.startAfterDocument(startAfter);
    final qs = await q.get();
    return qs.docs.map(MessageResponse.fromDoc).toList().reversed.toList();
  }

  @override
  Future<void> sendText(
    String roomId,
    String text, {
    required String meUid,
  }) async {
    try {
      final request = SendMessageRequest(
        type: 'text',
        text: text.trim(),
        senderId: meUid,
      );

      final ref =
          _db.collection('rooms').doc(roomId).collection('messages').doc();
      await ref.set(request.toMap());

      await _db.collection('rooms').doc(roomId).update({
        'lastMessage': text.trim(),
        'lastMessageAt': FieldValue.serverTimestamp(),
        'lastMessageSender': meUid,
      });

      Log.info('Message sent successfully to room: $roomId');
    } catch (e) {
      Log.error('Failed to send message: $e');
      rethrow;
    }
  }

  CollectionReference _members(String roomId) =>
      _db.collection('rooms').doc(roomId).collection('members');

  @override
  Future<void> ackDelivered(
    String roomId, {
    DateTime? upToCreatedAt,
    int? upToSeq,
    required String meUid,
  }) async {
    try {
      final request = UpdateMemberRequest(
        lastDeliveredAt: upToCreatedAt,
        lastDeliveredSeq: upToSeq,
      );

      await _members(
        roomId,
      ).doc(meUid).set(request.toMap(), SetOptions(merge: true));
      Log.info('Delivered acknowledged for user: $meUid in room: $roomId');
    } catch (e) {
      Log.error('Failed to acknowledge delivered: $e');
      rethrow;
    }
  }

  @override
  Future<void> markRead(
    String roomId, {
    DateTime? upToCreatedAt,
    int? upToSeq,
    required String meUid,
  }) async {
    try {
      final request = UpdateMemberRequest(
        lastReadAt: upToCreatedAt,
        lastReadSeq: upToSeq,
      );

      await _members(
        roomId,
      ).doc(meUid).set(request.toMap(), SetOptions(merge: true));
      Log.info('Read marked for user: $meUid in room: $roomId');
    } catch (e) {
      Log.error('Failed to mark read: $e');
      rethrow;
    }
  }

  @override
  Future<void> setTyping(
    String roomId, {
    required String meUid,
    required bool typing,
  }) async {
    try {
      final ref = _db
          .collection('rooms')
          .doc(roomId)
          .collection('presence')
          .doc(meUid);
      await ref.set({
        'typing': typing,
        'updatedAt': DateTime.now(),
      }, SetOptions(merge: true));
      Log.info('Typing status updated: $meUid -> $typing in room: $roomId');
    } catch (e) {
      Log.error('Failed to set typing status: $e');
      rethrow;
    }
  }

  @override
  Stream<bool> watchTyping(String roomId, String otherUid) => _db
      .collection('rooms')
      .doc(roomId)
      .collection('presence')
      .doc(otherUid)
      .snapshots()
      .map((d) => (d.data()?['typing'] as bool?) ?? false);

  @override
  Future<int> countUnreadSimple(
    String roomId, {
    required DateTime? myLastReadAt,
  }) async {
    try {
      if (myLastReadAt == null) {
        final qs =
            await _db
                .collection('rooms')
                .doc(roomId)
                .collection('messages')
                .where(
                  'createdAt',
                  isGreaterThan: DateTime.fromMillisecondsSinceEpoch(0),
                )
                .count()
                .get();
        return qs.count ?? 0;
      }
      final qs =
          await _db
              .collection('rooms')
              .doc(roomId)
              .collection('messages')
              .where('createdAt', isGreaterThan: myLastReadAt)
              .count()
              .get();
      return qs.count ?? 0;
    } catch (e) {
      Log.error('Failed to count unread messages: $e');
      return 0;
    }
  }
}
