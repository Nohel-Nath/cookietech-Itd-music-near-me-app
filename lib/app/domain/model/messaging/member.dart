class Member {
  final String uid;
  final String role; // 'owner' | 'admin' | 'member'
  final String status; // 'active' | 'left' | 'banned'
  final String name;
  final DateTime joinedAt;
  final DateTime? lastDeliveredAt;
  final DateTime? lastReadAt;
  final int? lastDeliveredSeq;
  final int? lastReadSeq;
  final DateTime? muteUntil;
  final String? roomId; // optional convenience for collection-group queries

  Member({
    required this.uid,
    required this.role,
    required this.status,
    required this.name,
    required this.joinedAt,
    this.lastDeliveredAt,
    this.lastReadAt,
    this.lastDeliveredSeq,
    this.lastReadSeq,
    this.muteUntil,
    this.roomId,
  });

  Member copyWith({
    String? uid,
    String? role,
    String? status,
    String? name,
    DateTime? joinedAt,
    DateTime? lastDeliveredAt,
    DateTime? lastReadAt,
    int? lastDeliveredSeq,
    int? lastReadSeq,
    DateTime? muteUntil,
    String? roomId,
  }) {
    return Member(
      uid: uid ?? this.uid,
      role: role ?? this.role,
      status: status ?? this.status,
      name: name ?? this.name,
      joinedAt: joinedAt ?? this.joinedAt,
      lastDeliveredAt: lastDeliveredAt ?? this.lastDeliveredAt,
      lastReadAt: lastReadAt ?? this.lastReadAt,
      lastDeliveredSeq: lastDeliveredSeq ?? this.lastDeliveredSeq,
      lastReadSeq: lastReadSeq ?? this.lastReadSeq,
      muteUntil: muteUntil ?? this.muteUntil,
      roomId: roomId ?? this.roomId,
    );
  }
}
