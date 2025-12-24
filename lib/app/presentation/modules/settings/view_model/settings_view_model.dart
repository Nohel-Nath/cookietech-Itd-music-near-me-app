
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/use_case/delete_account_use_case.dart';
import 'package:music_near_me/app/domain/use_case/logout_use_case.dart';

class SettingsViewModel extends ViewModel {
  late final DeleteAccountUseCase _deleteAccountUseCase =
      inject<DeleteAccountUseCase>();

  late final _logoutUseCase = inject<LogoutUseCase>();

  late final CommandState<void> deleteAccountCommand = createCommandState<void>(
    action: _deleteAccount,
  );

  Future<void> _deleteAccount() async {
    return await _deleteAccountUseCase.execute();
  }

  void deleteAccount() {
    deleteAccountCommand.execute();
  }

  void logout() {
    _logoutUseCase.execute();
  }
}
