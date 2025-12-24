import 'package:music_near_me/app/data/datasource/remote/end_points.dart';

final class Fileutlis {
  static String getNetworkImagePath(String filePath) {
    return '${ApiRoutes.baseUrl}$filePath';
  }
}
