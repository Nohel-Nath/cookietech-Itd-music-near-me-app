import 'package:cloud_firestore/cloud_firestore.dart';

class MemberResponse {
  final String uid;
  final String role;
  final String status;
  final String name;
  final Timestamp joinedAt;
  final Timestamp? lastDeliveredAt;
  final Timestamp? lastReadAt;
  final int? lastDeliveredSeq;
  final int? lastReadSeq;
  final Timestamp? muteUntil;

  const MemberResponse({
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
  });

  factory MemberResponse.fromDoc(DocumentSnapshot doc) {
    final data = doc.data()! as Map<String, dynamic>;
    return MemberResponse(
      uid: doc.id,
      role: data['role'] as String,
      status: data['status'] as String,
      name: data['name'] as String? ?? 'Unknown User',
      joinedAt: data['joinedAt'] as Timestamp,
      lastDeliveredAt: data['lastDeliveredAt'] as Timestamp?,
      lastReadAt: data['lastReadAt'] as Timestamp?,
      lastDeliveredSeq: (data['lastDeliveredSeq'] as num?)?.toInt(),
      lastReadSeq: (data['lastReadSeq'] as num?)?.toInt(),
      muteUntil: data['muteUntil'] as Timestamp?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'role': role,
      'status': status,
      'joinedAt': joinedAt,
      'name': name,
      'lastDeliveredAt': lastDeliveredAt,
      'lastReadAt': lastReadAt,
      'lastDeliveredSeq': lastDeliveredSeq,
      'lastReadSeq': lastReadSeq,
      'muteUntil': muteUntil,
    };
  }
}
