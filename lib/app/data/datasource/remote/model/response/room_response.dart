import 'package:cloud_firestore/cloud_firestore.dart';

class RoomResponse {
  final String id;
  final String type;
  final String? name;
  final String? photoUrl;
  final String createdBy;
  final Timestamp createdAt;
  final Timestamp? closedAt;
  final String? lastMessage;
  final Timestamp? lastMessageAt;
  final String? lastMessageSender;
  final int? messageSeq;

  const RoomResponse({
    required this.id,
    required this.type,
    required this.createdBy,
    required this.createdAt,
    this.name,
    this.photoUrl,
    this.closedAt,
    this.lastMessage,
    this.lastMessageAt,
    this.lastMessageSender,
    this.messageSeq,
  });

  factory RoomResponse.fromDoc(DocumentSnapshot doc) {
    final data = doc.data()! as Map<String, dynamic>;
    return RoomResponse(
      id: doc.id,
      type: data['type'] as String,
      createdBy: data['createdBy'] as String,
      createdAt: data['createdAt'] as Timestamp,
      name: data['name'] as String?,
      photoUrl: data['photoUrl'] as String?,
      closedAt: data['closedAt'] as Timestamp?,
      lastMessage: data['lastMessage'] as String?,
      lastMessageAt: data['lastMessageAt'] as Timestamp?,
      lastMessageSender: data['lastMessageSender'] as String?,
      messageSeq: (data['messageSeq'] as num?)?.toInt(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'type': type,
      'createdBy': createdBy,
      'createdAt': createdAt,
      'name': name,
      'photoUrl': photoUrl,
      'closedAt': closedAt,
      'lastMessage': lastMessage,
      'lastMessageAt': lastMessageAt,
      'lastMessageSender': lastMessageSender,
      'messageSeq': messageSeq,
    };
  }
}
