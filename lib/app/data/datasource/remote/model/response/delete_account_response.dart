class DeleteAccountResponse {
  final String message;

  const DeleteAccountResponse({
    required this.message,
  });

  factory DeleteAccountResponse.fromJson(dynamic json) {
    return DeleteAccountResponse(
      message: json['message'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
    };
  }
}
