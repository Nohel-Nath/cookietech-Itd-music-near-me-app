class PaymentMethodResponse {
  final String? id;
  final String? userId;
  final String? stripePaymentMethodId;
  final String? type;
  final String? purpose;
  final String? lastFour;
  final String? brand;
  final bool? isDefaultForPurpose;
  final String? createdAt;

  const PaymentMethodResponse({
    this.id,
    this.userId,
    this.stripePaymentMethodId,
    this.type,
    this.purpose,
    this.lastFour,
    this.brand,
    this.isDefaultForPurpose,
    this.createdAt,
  });

  factory PaymentMethodResponse.fromJson(Map<String, dynamic> json) {
    return PaymentMethodResponse(
      id: json['id'] as String?,
      userId: json['user_id'] as String?,
      stripePaymentMethodId: json['stripe_payment_method_id'] as String?,
      type: json['type'] as String?,
      purpose: json['purpose'] as String?,
      lastFour: json['last_four'] as String?,
      brand: json['brand'] as String?,
      isDefaultForPurpose: json['is_default_for_purpose'] as bool?,
      createdAt: json['created_at'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'stripe_payment_method_id': stripePaymentMethodId,
      'type': type,
      'purpose': purpose,
      'last_four': lastFour,
      'brand': brand,
      'is_default_for_purpose': isDefaultForPurpose,
      'created_at': createdAt,
    };
  }

  @override
  String toString() {
    return 'PaymentMethodResponse(id: $id, userId: $userId, stripePaymentMethodId: $stripePaymentMethodId, type: $type, purpose: $purpose, lastFour: $lastFour, brand: $brand, isDefaultForPurpose: $isDefaultForPurpose, createdAt: $createdAt)';
  }
}
