class ReadAllNotificationsResponse {
  final String message;

  const ReadAllNotificationsResponse({
    required this.message,
  });

  factory ReadAllNotificationsResponse.fromJson(dynamic json) {
    return ReadAllNotificationsResponse(
      message: json['message'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
    };
  }
}
