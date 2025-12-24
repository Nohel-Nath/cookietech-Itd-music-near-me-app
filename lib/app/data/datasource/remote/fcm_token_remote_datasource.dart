
import 'package:music_near_me/app/data/datasource/remote/base_datasource_impl.dart';
import 'package:music_near_me/app/data/datasource/remote/end_points.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/fcm_token_request.dart';


abstract class FcmTokenRemoteDatasource {
  /// Send FCM token to server
  ///
  /// Returns void on success
  /// Throws [NetworkException] if request fails
  Future<void> sendFcmToken(FcmTokenRequest request);
}

class FcmTokenRemoteDatasourceImpl extends BaseDatasourceImpl
    implements FcmTokenRemoteDatasource {
  final FcmTokensApi route = ApiRoutes.fcmTokens;

  @override
  Future<void> sendFcmToken(FcmTokenRequest request) async {
    await client.post(
      route.sendToken,
      data: request.toJson(),
      parser: (data) => null, // We don't need to parse response
    );
  }
}
