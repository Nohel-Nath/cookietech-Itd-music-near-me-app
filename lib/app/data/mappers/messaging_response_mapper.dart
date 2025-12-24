  
import 'package:music_near_me/app/data/datasource/remote/model/response/room_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/member_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/message_response.dart';
import 'package:music_near_me/app/domain/model/messaging/room.dart';
import 'package:music_near_me/app/domain/model/messaging/member.dart';
import 'package:music_near_me/app/domain/model/messaging/message.dart';
import 'package:music_near_me/app/utlis/date_time_utils.dart';


/// Mapper extensions for Messaging response models

extension RoomResponseMapper on RoomResponse {
  /// Maps [RoomResponse] (DTO) to the Domain [Room] entity.
  Room toDomain() {
    return Room(
      id: id,
      type: type,
      createdBy: createdBy,
  
      createdAt: DateTimeutlis.parseToLocal(createdAt),
      name: name,
      photoUrl: photoUrl,
      closedAt: DateTimeutlis.parseToLocalNullable(closedAt),
      lastMessage: lastMessage,
      lastMessageAt: DateTimeutlis.parseToLocalNullable(lastMessageAt),

      lastMessageSender: lastMessageSender,
      messageSeq: messageSeq,
    );
  }
}

extension MemberResponseMapper on MemberResponse {
  /// Maps [MemberResponse] (DTO) to the Domain [Member] entity.
  Member toDomain() {
    return Member(
      uid: uid,
      role: role,
      status: status,
      name: name,
  
      joinedAt: DateTimeutlis.parseToLocal(joinedAt),
      lastDeliveredAt: DateTimeutlis.parseToLocalNullable(lastDeliveredAt),
      lastReadAt: DateTimeutlis.parseToLocalNullable(lastReadAt),
      lastDeliveredSeq: lastDeliveredSeq,
      lastReadSeq: lastReadSeq,
      muteUntil: DateTimeutlis.parseToLocalNullable(muteUntil),


    );
  }
}

extension MessageResponseMapper on MessageResponse {
  /// Maps [MessageResponse] (DTO) to the Domain [Message] entity.
  Message toDomain() {
    return Message(
      id: id,
      seq: seq,
      type: type,
      text: text,
      senderId: senderId,
  
      createdAt: DateTimeutlis.parseToLocalNullable(createdAt),


    );
  }
}

