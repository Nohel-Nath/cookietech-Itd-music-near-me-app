import 'package:music_near_me/app/domain/model/payment_method.dart';
import 'package:music_near_me/app/domain/repository/payment_repository.dart';


class ConfirmSetupUseCase {
  final PaymentRepository _paymentRepository;

  ConfirmSetupUseCase(this._paymentRepository);

  /// Confirms the setup intent and saves the payment method
  ///
  /// Parameters:
  /// - [setupIntentId]: The setup intent ID from Stripe
  /// - [paymentMethodId]: The payment method ID from Stripe
  /// - [purpose]: The purpose of the payment method (e.g., 'payment')
  ///
  /// Returns [PaymentMethod] containing the saved payment method details
  /// Throws [NetworkException] if request fails
  Future<PaymentMethod> execute({
    required String setupIntentId,
    required String paymentMethodId,
    required String purpose,
  }) async {
    return await _paymentRepository.confirmSetup(
      setupIntentId: setupIntentId,
      paymentMethodId: paymentMethodId,
      purpose: purpose,
    );
  }
}
