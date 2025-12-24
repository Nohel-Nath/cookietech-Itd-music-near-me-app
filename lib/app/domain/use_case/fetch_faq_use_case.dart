import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/faq.dart';
import 'package:music_near_me/app/domain/repository/help_center_repository.dart';



/// Use case for fetching FAQ data
class FetchFaqUseCase {
  late final HelpCenterRepository _helpCenterRepository = inject<HelpCenterRepository>();

  FetchFaqUseCase();

  /// Executes the fetch FAQ flow and returns [HelpCenterFaqData].
  ///
  /// Throws on failure.
  Future<HelpCenterFaqData> execute() async {
    return await _helpCenterRepository.getFaqs();
  }
}
