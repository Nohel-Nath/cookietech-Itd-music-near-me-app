import 'package:music_near_me/app/data/datasource/remote/fcm_token_remote_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/fcm_token_request.dart';
import 'package:music_near_me/app/domain/repository/fcm_token_repository.dart';


class FcmTokenRepositoryImpl implements FcmTokenRepository {
  final FcmTokenRemoteDatasource _remoteDataSource;

  FcmTokenRepositoryImpl(this._remoteDataSource);

  @override
  Future<void> sendFcmToken({
    required String token,
    required String deviceId,
    required String deviceType,
    required String deviceInfo,
  }) async {
    final request = FcmTokenRequest(
      token: token,
      deviceId: deviceId,
      deviceType: deviceType,
      deviceInfo: deviceInfo,
    );
    
    await _remoteDataSource.sendFcmToken(request);
  }
}
