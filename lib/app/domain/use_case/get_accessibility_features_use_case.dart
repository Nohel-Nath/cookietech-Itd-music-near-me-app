
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/accessibility_feature.dart';
import 'package:music_near_me/app/domain/repository/reference_repository.dart';


/// Use case for fetching the list of available accessibility features.
class GetAccessibilityFeaturesUseCase {
  late final ReferenceRepository _referenceRepository = inject<ReferenceRepository>();

  GetAccessibilityFeaturesUseCase();

  /// Executes the use case and returns a list of [AccessibilityFeature] objects.
  ///
  /// Throws on failure.
  Future<List<AccessibilityFeature>> execute() async {
    return await _referenceRepository.getAccessibilityFeatures();
  }
}
