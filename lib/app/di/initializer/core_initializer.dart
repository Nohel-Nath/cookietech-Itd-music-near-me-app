import '../../data/datasource/local/storage/shared_pref/shared_pref_storage.dart';
import '../../data/datasource/local/storage/storage_service.dart';
import '../../data/session_service/session_manager.dart';
import '../../data/session_service/session_service.dart';
import '../service_locator.dart';
import 'initializer.dart';

class CoreInitializer implements Initializer {
  @override
  Future<void> init() async {
    // Register Storage Service
    getIt.registerLazySingleton<StorageService>(
      () => SharedPrefsStorageService(),
    );

    getIt.registerSingletonAsync<SessionService>(
      () => SessionManager.create(storage: getIt<StorageService>()),
    );
  }
}
