
import 'package:music_near_me/app/core/state_management/state/state.dart';




/// Mixin to add unified step-flow signaling to step ViewModels.
/// - Parent can request validation via [requestValidate]
/// - Step widget listens to [validateSignal] and performs local validation
/// - On success, the widget calls the provided onSuccess callback passed from parent
mixin StepFlowMixin {
  // Emits an incrementing int each time validation is requested
  late final MutableState<int> nextSignal = MutableState<int>(initialValue: 0);

  void requestValidate() {
    nextSignal.value = nextSignal.value + 1;
  }
}
