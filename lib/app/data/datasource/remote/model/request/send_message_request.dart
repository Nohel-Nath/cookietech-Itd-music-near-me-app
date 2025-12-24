import 'package:cloud_firestore/cloud_firestore.dart';

class SendMessageRequest {
  final String type;
  final String text;
  final String senderId;
  final int? seq;

  const SendMessageRequest({
    required this.type,
    required this.text,
    required this.senderId,
    this.seq,
  });

  Map<String, dynamic> toMap() {
    return {
      'type': type,
      'text': text,
      'senderId': senderId,
      'createdAt': FieldValue.serverTimestamp(),
      if (seq != null) 'seq': seq,
    };
  }
}
