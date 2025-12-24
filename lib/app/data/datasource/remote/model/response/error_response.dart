class ErrorResponse {
  final String? message;
  final String? description;
  final String? reason;
  final int? statusCode;

  ErrorResponse({this.message, this.description, this.reason, this.statusCode});

  factory ErrorResponse.fromJson(dynamic json) {
    return ErrorResponse(
      message: json['message'] as String?,
      description: json['detail'] as String?,
      reason: json['reason'] as String?,
      statusCode: json['statusCode'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'description': description,
      'reason': reason,
      'statusCode': statusCode,
    };
  }

  @override
  String toString() {
    return 'CommonError( message: $message, description: $description, reason: $reason, statusCode: $statusCode)';
  }
}
