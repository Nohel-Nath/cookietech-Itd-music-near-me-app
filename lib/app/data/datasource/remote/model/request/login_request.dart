class LoginRequest {
  final String username;
  final String password;

  LoginRequest({
    required this.username,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      'email': username,
      'password': password,
    };
  }

  // Convert to form data format
  String toFormData() {
    return 'username=${Uri.encodeComponent(username)}&password=${Uri.encodeComponent(password)}';
  }
} 