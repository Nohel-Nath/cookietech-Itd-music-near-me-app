class ConfirmSetupRequest {
  final String setupIntentId;
  final String paymentMethodId;
  final String purpose;

  const ConfirmSetupRequest({
    required this.setupIntentId,
    required this.paymentMethodId,
    required this.purpose,
  });

  Map<String, dynamic> toJson() {
    return {
      'setup_intent_id': setupIntentId,
      'payment_method_id': paymentMethodId,
      'purpose': purpose,
    };
  }

  @override
  String toString() {
    return 'ConfirmSetupRequest(setupIntentId: $setupIntentId, paymentMethodId: $paymentMethodId, purpose: $purpose)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ConfirmSetupRequest &&
        other.setupIntentId == setupIntentId &&
        other.paymentMethodId == paymentMethodId &&
        other.purpose == purpose;
  }

  @override
  int get hashCode {
    return setupIntentId.hashCode ^
        paymentMethodId.hashCode ^
        purpose.hashCode;
  }

  /// Creates a copy of this request with the given fields replaced with new values
  ConfirmSetupRequest copyWith({
    String? setupIntentId,
    String? paymentMethodId,
    String? purpose,
  }) {
    return ConfirmSetupRequest(
      setupIntentId: setupIntentId ?? this.setupIntentId,
      paymentMethodId: paymentMethodId ?? this.paymentMethodId,
      purpose: purpose ?? this.purpose,
    );
  }
}
