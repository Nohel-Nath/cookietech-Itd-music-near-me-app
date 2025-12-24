import 'package:music_near_me/app/data/datasource/remote/model/request/setup_intent_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/confirm_setup_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/charge_payment_request.dart';
import 'package:music_near_me/app/data/datasource/remote/payment_datasource.dart';
import 'package:music_near_me/app/data/mappers/payment_method_response_mapper.dart';
import 'package:music_near_me/app/data/mappers/setup_intent_response_mapper.dart';
import 'package:music_near_me/app/domain/model/payment_method.dart';
import 'package:music_near_me/app/domain/model/setup_intent.dart';
import 'package:music_near_me/app/domain/model/setup_intent_purpose.dart';
import 'package:music_near_me/app/domain/repository/payment_repository.dart';

  

class PaymentRepositoryImpl implements PaymentRepository {
  final PaymentRemoteDatasource _remoteDatasource;

  PaymentRepositoryImpl(this._remoteDatasource);

  @override
  Future<List<PaymentMethod>> getPaymentMethods() async {
    final response = await _remoteDatasource.getPaymentMethods();
    return response.map((paymentMethodResponse) => paymentMethodResponse.toPaymentMethod()).toList();
  }

  @override
  Future<SetupIntent> createSetupIntent(SetupIntentPurpose purpose) async {
    final request = SetupIntentRequest.fromPurpose(purpose);
    final response = await _remoteDatasource.createSetupIntent(request);
    return response.toSetupIntent();
  }

  @override
  Future<PaymentMethod> confirmSetup({
    required String setupIntentId,
    required String paymentMethodId,
    required String purpose,
  }) async {
    final request = ConfirmSetupRequest(
      setupIntentId: setupIntentId,
      paymentMethodId: paymentMethodId,
      purpose: purpose,
    );
    final response = await _remoteDatasource.confirmSetup(request);
    return response.toPaymentMethod();
  }

  @override
  Future<Map<String, dynamic>> chargePaymentMethod({
    required String bookingId,
    required String paymentMethodId,
  }) async {
    final request = ChargePaymentRequest(
      bookingId: bookingId,
      paymentMethodId: paymentMethodId,
    );
    final response = await _remoteDatasource.chargePaymentMethod(request);
    return response.toJson();
  }
}
