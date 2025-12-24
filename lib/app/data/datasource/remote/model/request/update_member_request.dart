import 'package:cloud_firestore/cloud_firestore.dart';

class UpdateMemberRequest {
  final DateTime? lastDeliveredAt;
  final DateTime? lastReadAt;
  final int? lastDeliveredSeq;
  final int? lastReadSeq;
  final DateTime? muteUntil;

  const UpdateMemberRequest({
    this.lastDeliveredAt,
    this.lastReadAt,
    this.lastDeliveredSeq,
    this.lastReadSeq,
    this.muteUntil,
  });

  Map<String, dynamic> toMap() {
    final Map<String, dynamic> data = {};
    if (lastDeliveredAt != null) {
      data['lastDeliveredAt'] = Timestamp.fromDate(lastDeliveredAt!);
    }
    if (lastReadAt != null) {
      data['lastReadAt'] = Timestamp.fromDate(lastReadAt!);
    }
    if (lastDeliveredSeq != null) {
      data['lastDeliveredSeq'] = lastDeliveredSeq;
    }
    if (lastReadSeq != null) {
      data['lastReadSeq'] = lastReadSeq;
    }
    if (muteUntil != null) {
      data['muteUntil'] = Timestamp.fromDate(muteUntil!);
    }
    return data;
  }
}
