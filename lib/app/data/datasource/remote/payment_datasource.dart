import 'package:music_near_me/app/data/datasource/remote/base_datasource_impl.dart';
import 'package:music_near_me/app/data/datasource/remote/end_points.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/charge_payment_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/confirm_setup_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/setup_intent_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/charge_payment_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/payment_method_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/setup_intent_response.dart';



abstract class PaymentRemoteDatasource {
  /// Create a checkout session for payment processing
  ///
  /// Returns [Map<String, dynamic>] containing checkout session details
  /// Throws [NetworkException] if request fails
  Future<Map<String, dynamic>> createCheckoutSession(Map<String, dynamic> request);

  /// Create a payment intent for future payments
  ///
  /// Returns [Map<String, dynamic>] containing payment intent details
  /// Throws [NetworkException] if request fails
  Future<Map<String, dynamic>> createPaymentIntent(Map<String, dynamic> request);

  /// Confirm a payment
  ///
  /// Returns [Map<String, dynamic>] containing payment confirmation details
  /// Throws [NetworkException] if request fails
  Future<Map<String, dynamic>> confirmPayment(Map<String, dynamic> request);

  /// Create a setup intent for saving payment methods
  ///
  /// Returns [SetupIntentResponse] containing setup intent details
  /// Throws [NetworkException] if request fails
  Future<SetupIntentResponse> createSetupIntent(SetupIntentRequest request);

  /// Get user's payment methods
  ///
  /// Returns [List<PaymentMethodResponse>] containing user's saved payment methods
  /// Throws [NetworkException] if request fails
  Future<List<PaymentMethodResponse>> getPaymentMethods();

  /// Confirm setup intent and save payment method
  ///
  /// Returns [PaymentMethodResponse] containing the saved payment method details
  /// Throws [NetworkException] if request fails
  Future<PaymentMethodResponse> confirmSetup(ConfirmSetupRequest request);

  /// Charge payment method for booking
  ///
  /// Returns [ChargePaymentResponse] containing the payment charge details
  /// Throws [NetworkException] if request fails
  Future<ChargePaymentResponse> chargePaymentMethod(ChargePaymentRequest request);

  /// Delete a payment method
  ///
  /// Returns [Map<String, dynamic>] containing deletion confirmation
  /// Throws [NetworkException] if request fails
  Future<Map<String, dynamic>> deletePaymentMethod(String paymentMethodId);

  /// Process a refund
  ///
  /// Returns [Map<String, dynamic>] containing refund details
  /// Throws [NetworkException] if request fails
  Future<Map<String, dynamic>> processRefund(Map<String, dynamic> request);

  /// Get payment history
  ///
  /// Returns [Map<String, dynamic>] containing payment history
  /// Throws [NetworkException] if request fails
  Future<Map<String, dynamic>> getPaymentHistory({int? page, int? size});

  /// Setup host account for payments
  ///
  /// Returns [Map<String, dynamic>] containing account setup details
  /// Throws [NetworkException] if request fails
  Future<Map<String, dynamic>> setupHostAccount(Map<String, dynamic> request);

  /// Get host account status
  ///
  /// Returns [Map<String, dynamic>] containing account status
  /// Throws [NetworkException] if request fails
  Future<Map<String, dynamic>> getHostAccountStatus();

  /// Process host payout for a specific booking
  ///
  /// Returns [Map<String, dynamic>] containing payout details
  /// Throws [NetworkException] if request fails
  Future<Map<String, dynamic>> processHostPayout(String bookingId, Map<String, dynamic> request);

  /// Get host earnings
  ///
  /// Returns [Map<String, dynamic>] containing earnings data
  /// Throws [NetworkException] if request fails
  Future<Map<String, dynamic>> getHostEarnings({int? page, int? size});
}

class PaymentRemoteDatasourceImpl extends BaseDatasourceImpl implements PaymentRemoteDatasource {
  @override
  Future<Map<String, dynamic>> createCheckoutSession(Map<String, dynamic> request) async {
    return await client.post<Map<String, dynamic>>(
      ApiRoutes.payments.createCheckoutSession,
      data: request,
      parser: (data) => data as Map<String, dynamic>,
    );
  }

  @override
  Future<Map<String, dynamic>> createPaymentIntent(Map<String, dynamic> request) async {
    return await client.post<Map<String, dynamic>>(
      ApiRoutes.payments.createPaymentIntent,
      data: request,
      parser: (data) => data as Map<String, dynamic>,
    );
  }

  @override
  Future<Map<String, dynamic>> confirmPayment(Map<String, dynamic> request) async {
    return await client.post<Map<String, dynamic>>(
      ApiRoutes.payments.confirmPayment,
      data: request,
      parser: (data) => data as Map<String, dynamic>,
    );
  }

  @override
  Future<SetupIntentResponse> createSetupIntent(SetupIntentRequest request) async {
    return await client.post<SetupIntentResponse>(
      ApiRoutes.payments.setupIntent,
      data: request.toJson(),
      parser: (data) => SetupIntentResponse.fromJson(data as Map<String, dynamic>),
    );
  }

  @override
  Future<List<PaymentMethodResponse>> getPaymentMethods() async {
    return await client.get<List<PaymentMethodResponse>>(
      ApiRoutes.paymentMethods.getPaymentMethods,
      parser: (data) {
        if (data is List) {
          return data.map((item) => PaymentMethodResponse.fromJson(item as Map<String, dynamic>)).toList();
        }
        return <PaymentMethodResponse>[];
      },
    );
  }

  @override
  Future<PaymentMethodResponse> confirmSetup(ConfirmSetupRequest request) async {
    return await client.post<PaymentMethodResponse>(
      ApiRoutes.paymentMethods.confirmSetupIntent,
      data: request.toJson(),
      parser: (data) => PaymentMethodResponse.fromJson(data as Map<String, dynamic>),
    );
  }

  @override
  Future<ChargePaymentResponse> chargePaymentMethod(ChargePaymentRequest request) async {
    return await client.post<ChargePaymentResponse>(
      ApiRoutes.payments.chargePaymentMethod,
      data: request.toJson(),
      parser: (data) => ChargePaymentResponse.fromJson(data as Map<String, dynamic>),
    );
  }

  @override
  Future<Map<String, dynamic>> deletePaymentMethod(String paymentMethodId) async {
    return await client.delete<Map<String, dynamic>>(
      ApiRoutes.paymentMethods.deletePaymentMethod(paymentMethodId),
      parser: (data) => data as Map<String, dynamic>,
    );
  }

  @override
  Future<Map<String, dynamic>> processRefund(Map<String, dynamic> request) async {
    return await client.post<Map<String, dynamic>>(
      ApiRoutes.payments.refund,
      data: request,
      parser: (data) => data as Map<String, dynamic>,
    );
  }

  @override
  Future<Map<String, dynamic>> getPaymentHistory({int? page, int? size}) async {
    final queryParams = <String, String>{};
    if (page != null) queryParams['page'] = page.toString();
    if (size != null) queryParams['size'] = size.toString();

    return await client.get<Map<String, dynamic>>(
      ApiRoutes.payments.paymentHistory,
      queryParameters: queryParams.isNotEmpty ? queryParams : null,
      parser: (data) => data as Map<String, dynamic>,
    );
  }

  @override
  Future<Map<String, dynamic>> setupHostAccount(Map<String, dynamic> request) async {
    return await client.post<Map<String, dynamic>>(
      ApiRoutes.payments.setupHostAccount,
      data: request,
      parser: (data) => data as Map<String, dynamic>,
    );
  }

  @override
  Future<Map<String, dynamic>> getHostAccountStatus() async {
    return await client.get<Map<String, dynamic>>(
      ApiRoutes.payments.getHostAccountStatus,
      parser: (data) => data as Map<String, dynamic>,
    );
  }

  @override
  Future<Map<String, dynamic>> processHostPayout(String bookingId, Map<String, dynamic> request) async {
    return await client.post<Map<String, dynamic>>(
      ApiRoutes.payments.processHostPayout(bookingId),
      data: request,
      parser: (data) => data as Map<String, dynamic>,
    );
  }

  @override
  Future<Map<String, dynamic>> getHostEarnings({int? page, int? size}) async {
    final queryParams = <String, String>{};
    if (page != null) queryParams['page'] = page.toString();
    if (size != null) queryParams['size'] = size.toString();

    return await client.get<Map<String, dynamic>>(
      ApiRoutes.payments.getHostEarnings,
      queryParameters: queryParams.isNotEmpty ? queryParams : null,
      parser: (data) => data as Map<String, dynamic>,
    );
  }
}
