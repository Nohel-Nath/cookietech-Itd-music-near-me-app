import 'package:music_near_me/app/data/datasource/remote/base_datasource_impl.dart';
import 'package:music_near_me/app/data/datasource/remote/end_points.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/faq_response.dart';


abstract class HelpCenterRemoteDataSource {
  /// Get FAQs with categories
  /// 
  /// Returns [FaqResponse] containing all FAQ data organized by categories
  /// Throws [NetworkException] if request fails
  Future<FaqResponse> getFaqs();
}

class HelpCenterRemoteDataSourceImpl extends BaseDatasourceImpl
    implements HelpCenterRemoteDataSource {

  @override
  Future<FaqResponse> getFaqs() async {
    return await client.get<FaqResponse>(
      ApiRoutes.helpCenter.getFaqs,
      parser: (data) => FaqResponse.fromJson(data),
    );
  }
}
