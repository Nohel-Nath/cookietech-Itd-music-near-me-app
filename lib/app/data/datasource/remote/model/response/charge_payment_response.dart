class ChargePaymentResponse {
  final bool? success;
  final String? paymentIntentId;
  final String? status;
  final String? bookingId;
  final bool? requiresAction;

  const ChargePaymentResponse({
    this.success,
    this.paymentIntentId,
    this.status,
    this.bookingId,
    this.requiresAction,
  });

  factory ChargePaymentResponse.fromJson(Map<String, dynamic> json) {
    return ChargePaymentResponse(
      success: json['success'] as bool?,
      paymentIntentId: json['payment_intent_id'] as String?,
      status: json['status'] as String?,
      bookingId: json['booking_id'] as String?,
      requiresAction: json['requires_action'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'payment_intent_id': paymentIntentId,
      'status': status,
      'booking_id': bookingId,
      'requires_action': requiresAction,
    };
  }

  @override
  String toString() {
    return 'ChargePaymentResponse(success: $success, paymentIntentId: $paymentIntentId, status: $status, bookingId: $bookingId, requiresAction: $requiresAction)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ChargePaymentResponse &&
        other.success == success &&
        other.paymentIntentId == paymentIntentId &&
        other.status == status &&
        other.bookingId == bookingId &&
        other.requiresAction == requiresAction;
  }

  @override
  int get hashCode {
    return success.hashCode ^
        paymentIntentId.hashCode ^
        status.hashCode ^
        bookingId.hashCode ^
        requiresAction.hashCode;
  }

  /// Creates a copy of this response with the given fields replaced with new values
  ChargePaymentResponse copyWith({
    bool? success,
    String? paymentIntentId,
    String? status,
    String? bookingId,
    bool? requiresAction,
  }) {
    return ChargePaymentResponse(
      success: success ?? this.success,
      paymentIntentId: paymentIntentId ?? this.paymentIntentId,
      status: status ?? this.status,
      bookingId: bookingId ?? this.bookingId,
      requiresAction: requiresAction ?? this.requiresAction,
    );
  }
}
