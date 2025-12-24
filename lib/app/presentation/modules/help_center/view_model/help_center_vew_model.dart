  
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/faq.dart';
import 'package:music_near_me/app/domain/use_case/fetch_faq_use_case.dart';

class HelpCenterVewModel extends ViewModel {
  late final FetchFaqUseCase _fetchFaqUseCase = inject<FetchFaqUseCase>();

  late final CommandState<HelpCenterFaqData> fetchFaqCommand = 
      createCommandState<HelpCenterFaqData>(action: _fetchFaqs);

  Future<HelpCenterFaqData> _fetchFaqs() async {
    return await _fetchFaqUseCase.execute();
  }

  void loadFaqs() {
    fetchFaqCommand.execute();
  }
}
