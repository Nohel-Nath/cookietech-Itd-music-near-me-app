
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/vehicle_type.dart';
import 'package:music_near_me/app/domain/repository/reference_repository.dart';

/// Use case for fetching the list of available vehicle types.
class GetVehicleTypesUseCase {
  late final ReferenceRepository _referenceRepository = inject<ReferenceRepository>();

  GetVehicleTypesUseCase();

  /// Executes the use case and returns a list of [VehicleType] objects.
  ///
  /// Throws on failure.
  Future<List<VehicleType>> execute() async {
    return await _referenceRepository.getVehicleTypes();
  }
}
