import 'package:music_near_me/app/di/initializer/repository_initializer.dart';
import 'package:music_near_me/app/di/initializer/use_case_initializer.dart';
import 'core_initializer.dart';
import 'data_source_initializer.dart';
import 'initializer.dart';
import 'network_initializer.dart';


class DiInitializer implements Initializer {
  @override
  Future<void> init() async {
    await CoreInitializer().init();
    await NetworkInitializer().init();
    await DataSourceInitializer().init();
    await RepositoryInitializer().init();
    await UseCaseInitializer().init();
  }
}
