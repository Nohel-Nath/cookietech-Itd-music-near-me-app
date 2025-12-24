class ChargePaymentRequest {
  final String bookingId;
  final String paymentMethodId;

  const ChargePaymentRequest({
    required this.bookingId,
    required this.paymentMethodId,
  });

  Map<String, dynamic> toJson() {
    return {
      'booking_id': bookingId,
      'payment_method_id': paymentMethodId,
    };
  }

  @override
  String toString() {
    return 'ChargePaymentRequest(bookingId: $bookingId, paymentMethodId: $paymentMethodId)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ChargePaymentRequest &&
        other.bookingId == bookingId &&
        other.paymentMethodId == paymentMethodId;
  }

  @override
  int get hashCode {
    return bookingId.hashCode ^ paymentMethodId.hashCode;
  }

  /// Creates a copy of this request with the given fields replaced with new values
  ChargePaymentRequest copyWith({
    String? bookingId,
    String? paymentMethodId,
  }) {
    return ChargePaymentRequest(
      bookingId: bookingId ?? this.bookingId,
      paymentMethodId: paymentMethodId ?? this.paymentMethodId,
    );
  }
}
