import 'package:music_near_me/app/data/datasource/remote/model/response/payment_method_response.dart';
import 'package:music_near_me/app/domain/model/payment_method.dart';
import 'package:music_near_me/app/utlis/date_time_utils.dart';


extension PaymentMethodResponseMapper on PaymentMethodResponse {
  /// Maps a [PaymentMethodResponse] (DTO) to the Domain [PaymentMethod] entity.
  PaymentMethod toPaymentMethod() {
    return PaymentMethod(
      id: id ?? '',
      userId: userId ?? '',
      stripePaymentMethodId: stripePaymentMethodId ?? '',
      type: type ?? 'card',
      purpose: purpose ?? 'payment',
      lastFour: lastFour ?? '',
      brand: brand ?? '',
      isDefaultForPurpose: isDefaultForPurpose ?? false,
      createdAt: DateTimeutlis.utcStringToLocal(createdAt),
  
    );
  }

}
