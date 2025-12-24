import 'package:equatable/equatable.dart';

class PaymentMethod extends Equatable {
  final String id;
  final String userId;
  final String stripePaymentMethodId;
  final String type;
  final String purpose;
  final String lastFour;
  final String brand;
  final bool isDefaultForPurpose;
  final DateTime createdAt;

  const PaymentMethod({
    required this.id,
    required this.userId,
    required this.stripePaymentMethodId,
    required this.type,
    required this.purpose,
    required this.lastFour,
    required this.brand,
    required this.isDefaultForPurpose,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        stripePaymentMethodId,
        type,
        purpose,
        lastFour,
        brand,
        isDefaultForPurpose,
        createdAt,
      ];

  @override
  String toString() {
    return 'PaymentMethod(id: $id, userId: $userId, stripePaymentMethodId: $stripePaymentMethodId, type: $type, purpose: $purpose, lastFour: $lastFour, brand: $brand, isDefaultForPurpose: $isDefaultForPurpose, createdAt: $createdAt)';
  }

  /// Creates a copy of this payment method with the given fields replaced with new values
  PaymentMethod copyWith({
    String? id,
    String? userId,
    String? stripePaymentMethodId,
    String? type,
    String? purpose,
    String? lastFour,
    String? brand,
    bool? isDefaultForPurpose,
    DateTime? createdAt,
  }) {
    return PaymentMethod(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      stripePaymentMethodId: stripePaymentMethodId ?? this.stripePaymentMethodId,
      type: type ?? this.type,
      purpose: purpose ?? this.purpose,
      lastFour: lastFour ?? this.lastFour,
      brand: brand ?? this.brand,
      isDefaultForPurpose: isDefaultForPurpose ?? this.isDefaultForPurpose,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  /// Gets the masked card number (e.g., "**** **** **** 1234")
  String get maskedCardNumber {
    return '**** **** **** $lastFour';
  }

  /// Gets the display name for the payment method (e.g., "Visa ending in 1234")
  String get displayName {
    return brand;
  }

  /// Backward compatibility getter for isDefault
  bool get isDefault => isDefaultForPurpose;

  /// Backward compatibility getter for last4
  String get last4 => lastFour;

}
