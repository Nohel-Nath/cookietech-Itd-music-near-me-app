
import 'package:music_near_me/app/core/constants/constants.dart';
import 'package:music_near_me/app/data/datasource/remote/client/dio_client.dart';
import 'package:music_near_me/app/data/datasource/remote/end_points.dart';
import 'package:music_near_me/app/data/datasource/remote/interceptors/auth_interceptor.dart';
import 'package:music_near_me/app/data/datasource/remote/interceptors/logging_interceptor.dart';
import 'package:music_near_me/app/data/datasource/remote/token_refresher.dart';
import 'package:music_near_me/app/data/session_service/session_service.dart';
import 'package:music_near_me/app/di/initializer/initializer.dart';
import 'package:music_near_me/app/di/service_locator.dart';


class NetworkInitializer implements Initializer {
  @override
  Future<void> init() async {
    final loggingInterceptor = LoggingInterceptor();

    // Register Refresh DioClient as HttpClient interface
    getIt.registerLazySingleton<NetworkClient>(
      () => DioClient(
        baseUrl: ApiRoutes.baseUrl,
        interceptors: (dio) {
          return [
            loggingInterceptor,
            // chuckerDioInterceptor,
          ];
        },
      ),
      instanceName: unauthorizedClient,
    );

    // Register DioClient as HttpClient interface
    getIt.registerLazySingleton<NetworkClient>(
      () => DioClient(
        baseUrl: ApiRoutes.baseUrl,
        interceptors: (dio) {
          return [
            loggingInterceptor,
            // chuckerDioInterceptor,
            AuthInterceptor(
              dio: dio,
              sessionService: getIt<SessionService>(),
              refresher: TokenRefresher(
                refreshDioClient: getIt.get<NetworkClient>(
                  instanceName: unauthorizedClient,
                ),
                refreshPath: ApiRoutes.auth.refresh,
              ),
            ),
          ];
        },
      ),
      instanceName: authorizedClient,
    );
  }
}
