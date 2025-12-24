import 'package:music_near_me/app/data/datasource/remote/client/dio_client.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/refresh_response.dart';

class TokenRefresher {
  final NetworkClient _dioClient;
  final String _refreshPath;

  TokenRefresher({
    required NetworkClient refreshDioClient,            // a Dio without this interceptor attached
    required String refreshPath, // e.g. '/auth/refresh'
  })  : _dioClient = refreshDioClient,
        _refreshPath = refreshPath;

  Future<RefreshResponse> refresh(String refreshToken,String? email,String? provider) async {
    final response = await _dioClient.post<RefreshResponse>(
      _refreshPath,
      data: {
        'refresh_token':refreshToken
      },
      parser: (data) => RefreshResponse.fromJson(data)
    );
    return response;
  }
}