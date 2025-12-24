class Room {
  final String id;
  final String type; // 'direct' | 'group'
  final String? name;
  final String? photoUrl;
  final String createdBy;
  final DateTime createdAt;
  final DateTime? closedAt;
  final String? lastMessage;
  final DateTime? lastMessageAt;
  final String? lastMessageSender;
  final int? messageSeq; // optional

  Room({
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

  Room copyWith({
    String? id,
    String? type,
    String? name,
    String? photoUrl,
    String? createdBy,
    DateTime? createdAt,
    DateTime? closedAt,
    String? lastMessage,
    DateTime? lastMessageAt,
    String? lastMessageSender,
    int? messageSeq,
  }) {
    return Room(
      id: id ?? this.id,
      type: type ?? this.type,
      name: name ?? this.name,
      photoUrl: photoUrl ?? this.photoUrl,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      closedAt: closedAt ?? this.closedAt,
      lastMessage: lastMessage ?? this.lastMessage,
      lastMessageAt: lastMessageAt ?? this.lastMessageAt,
      lastMessageSender: lastMessageSender ?? this.lastMessageSender,
      messageSeq: messageSeq ?? this.messageSeq,
    );
  }
}
