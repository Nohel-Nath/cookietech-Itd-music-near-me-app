
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/ai_content_suggestion.dart';
import 'package:music_near_me/app/domain/use_case/generate_ai_content_use_case.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/view_model/step_flow_mixin.dart';
import 'package:music_near_me/app/utlis/log.dart';

class ListingDescriptionViewModel extends ViewModel with StepFlowMixin {
  // Dependencies
  late final GenerateAiContentUseCase _generateAiContentUseCase = inject<GenerateAiContentUseCase>();

  // Form data state
  String _title = '';
  String _description = '';

  late GenerateAiContentParams _aiContentParams;

  // AI generation command
  late final CommandState<AiContentSuggestion> generateAiContentCommand =
      createCommandState<AiContentSuggestion>(
        action: () async {
          Log.debug("ai generation is calling");
          return await _generateAiContentUseCase.execute(_aiContentParams);
        }
      );

  String get title => _title;

  String get description => _description;

  // Validation
  bool get isValid => _hasValidTitle && _hasValidDescription;

  bool get _hasValidTitle => _title.trim().isNotEmpty;

  bool get _hasValidDescription => _description.trim().length >= 10;

  // Update methods
  void updateTitle(String title) {
    _title = title;
  }

  void updateDescription(String description) {
    _description = description;
  }

  // Get current data for saving
  String? get currentTitle => _title.trim().isEmpty ? null : _title.trim();

  String? get currentDescription => _description.trim().isEmpty ? null : _description.trim();

  // AI content generation

  // Update title and description from AI suggestion
  void applyAiSuggestion(AiContentSuggestion suggestion) {
    _title = suggestion.title;
    _description = suggestion.description;
  }

  void setParam(GenerateAiContentParams params) {
    _aiContentParams = params;
  }
}
