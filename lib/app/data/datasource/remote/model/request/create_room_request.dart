import 'package:cloud_firestore/cloud_firestore.dart';

class CreateRoomRequest {
  final String type;
  final String createdBy;
  final String? name;
  final String? photoUrl;

  const CreateRoomRequest({
    required this.type,
    required this.createdBy,
    this.name,
    this.photoUrl,
  });

  Map<String, dynamic> toMap() {
    return {
      'type': type,
      'createdBy': createdBy,
      'createdAt': FieldValue.serverTimestamp(),
      'name': name,
      'photoUrl': photoUrl,
    };
  }
}
