import 'package:music_near_me/app/data/datasource/remote/help_center_remote_datasource.dart';
import 'package:music_near_me/app/data/mappers/faq_response_mapper.dart';
import 'package:music_near_me/app/domain/model/faq.dart';
import 'package:music_near_me/app/domain/repository/help_center_repository.dart';

class HelpCenterRepositoryImpl implements HelpCenterRepository {
  final HelpCenterRemoteDataSource _remoteDataSource;

  HelpCenterRepositoryImpl(this._remoteDataSource);

  @override
  Future<HelpCenterFaqData> getFaqs() async {
    final response = await _remoteDataSource.getFaqs();
    return response.toDomain();
  }
}
