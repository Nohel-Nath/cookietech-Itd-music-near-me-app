class SwitchRoleResponse {
  final String? message;
  final String? role;

  SwitchRoleResponse({
    this.message,
    this.role,
  });

  factory SwitchRoleResponse.fromJson(dynamic json) {
    return SwitchRoleResponse(
      message: json['message'] as String?,
      role: json['role'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'role': role,
    };
  }
}