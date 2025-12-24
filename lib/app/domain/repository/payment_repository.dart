
import 'package:music_near_me/app/domain/model/payment_method.dart';
import 'package:music_near_me/app/domain/model/setup_intent.dart';
import 'package:music_near_me/app/domain/model/setup_intent_purpose.dart';


abstract class PaymentRepository {
  /// Get user's payment methods
  ///
  /// Returns [List<PaymentMethod>] containing user's saved payment methods
  /// Throws [NetworkException] if request fails
  Future<List<PaymentMethod>> getPaymentMethods();

  /// Create a setup intent for saving payment methods
  ///
  /// Returns [SetupIntent] containing setup intent details
  /// Throws [NetworkException] if request fails
  Future<SetupIntent> createSetupIntent(SetupIntentPurpose purpose);

  /// Confirm setup intent and save payment method
  ///
  /// Returns [PaymentMethod] containing the saved payment method details
  /// Throws [NetworkException] if request fails
  Future<PaymentMethod> confirmSetup({
    required String setupIntentId,
    required String paymentMethodId,
    required String purpose,
  });

  /// Charge payment method for booking
  ///
  /// Returns [Map<String, dynamic>] containing the payment charge details
  /// Throws [NetworkException] if request fails
  Future<Map<String, dynamic>> chargePaymentMethod({
    required String bookingId,
    required String paymentMethodId,
  });
}
