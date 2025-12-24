class SwitchRoleRequest {
  String role;

  SwitchRoleRequest({required this.role});

  Map<String, dynamic> toJson() {
    return {'role': role};
  }

  factory SwitchRoleRequest.fromJson(Map<String, dynamic> json) {
    return SwitchRoleRequest(role: json['role'] as String);
  }
}
