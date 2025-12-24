import 'package:cloud_firestore/cloud_firestore.dart';

class MessageResponse {
  final String id;
  final int? seq;
  final String type;
  final String text;
  final String senderId;
  final Timestamp? createdAt;

  const MessageResponse({
    required this.id,
    this.seq,
    required this.type,
    required this.text,
    required this.senderId,
    this.createdAt,
  });

  factory MessageResponse.fromDoc(DocumentSnapshot doc) {
    final data = doc.data()! as Map<String, dynamic>;
    return MessageResponse(
      id: doc.id,
      seq: (data['seq'] as num?)?.toInt(),
      type: data['type'] as String,
      text: data['text'] as String,
      senderId: data['senderId'] as String,
      createdAt: data['createdAt'] as Timestamp?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'seq': seq,
      'type': type,
      'text': text,
      'senderId': senderId,
      'createdAt': createdAt,
    };
  }
}
