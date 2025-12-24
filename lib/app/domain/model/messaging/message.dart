class Message {
  final String id;
  final int? seq; // optional
  final String type; // 'text'
  final String text;
  final String senderId;
  final DateTime? createdAt; // may be null locally until server ts arrives

  Message({
    required this.id,
    this.seq,
    required this.type,
    required this.text,
    required this.senderId,
    this.createdAt,
  });

  Message copyWith({
    String? id,
    int? seq,
    String? type,
    String? text,
    String? senderId,
    DateTime? createdAt,
  }) {
    return Message(
      id: id ?? this.id,
      seq: seq ?? this.seq,
      type: type ?? this.type,
      text: text ?? this.text,
      senderId: senderId ?? this.senderId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

enum MsgStatus { sent, delivered, seen }
