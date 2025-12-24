
import 'package:music_near_me/app/core/constants/constants.dart';
import 'package:music_near_me/app/data/datasource/remote/client/dio_client.dart';
import 'package:music_near_me/app/di/service_locator.dart';



abstract class BaseDatasourceImpl {
  late final NetworkClient client = inject<NetworkClient>(
    instanceName: authorizedClient,
  );
}
