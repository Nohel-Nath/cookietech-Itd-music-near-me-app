import '../../../../core/state_management/ViewModel.dart';

class BottomNavViewModel extends ViewModel {

  late final  _selectedIndex = createMutableState(initialValue: 0);
  late final  selectedIndex = _selectedIndex.asImmutable();

  void setSelectedIndex(int index) {
    _selectedIndex.value = index;
  }

}
