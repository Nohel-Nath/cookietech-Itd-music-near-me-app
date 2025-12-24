import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';

class AddParkingStepperViewModel extends ViewModel {
  final int totalSteps;

  late final MutableState<int> currentStep;

  AddParkingStepperViewModel({required this.totalSteps})
      : assert(totalSteps > 0) {
    currentStep = createMutableState<int>(initialValue: 0);
  }

  double get progress => (currentStep.value + 1) / totalSteps;

  void goToStep(int index) {
    if (index < 0 || index >= totalSteps) return;
    currentStep.value = index;
  }

  void nextStep() => goToStep(currentStep.value + 1);
  void previousStep() => goToStep(currentStep.value - 1);
}


