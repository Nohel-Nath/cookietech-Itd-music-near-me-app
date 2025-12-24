class SetupIntentResponse {
  final String? clientSecret;
  final String? setupIntentId;

  const SetupIntentResponse({
    this.clientSecret,
    this.setupIntentId,
  });

  factory SetupIntentResponse.fromJson(Map<String, dynamic> json) {
    return SetupIntentResponse(
      clientSecret: json['client_secret'] as String?,
      setupIntentId: json['setup_intent_id'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'client_secret': clientSecret,
      'setup_intent_id': setupIntentId,
    };
  }

  @override
  String toString() {
    return 'SetupIntentResponse(clientSecret: $clientSecret, setupIntentId: $setupIntentId)';
  }
}
