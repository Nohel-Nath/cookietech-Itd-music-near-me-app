import 'dart:convert';

class AppleLoginRequest {
  final String idToken;
  final String firstName;
  final String lastName;

  AppleLoginRequest({
    required this.idToken,
    required this.firstName,
    required this.lastName,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> payload = {
      'id_token': idToken,
    };
    
    if (firstName.isNotEmpty && lastName.isNotEmpty) {
      final userObject = {
        'name': {
          'firstName': firstName,
          'lastName': lastName,
        },
      };
      payload['user'] = jsonEncode(userObject);
    }
    
    return payload;
  }
}
