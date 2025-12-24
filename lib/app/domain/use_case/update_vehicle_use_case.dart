
import 'package:music_near_me/app/data/datasource/remote/model/request/update_vehicle_request.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/vehicle.dart';
import 'package:music_near_me/app/domain/repository/vehicle_repository.dart';

/// Parameters required to update a vehicle.
class UpdateVehicleParams {
  final String vehicleId;
  final String model;
  final String color;
  final String licensePlate;
  final String brand;
  final String year;
  final String vehicleTypeId;

  const UpdateVehicleParams({
    required this.vehicleId,
    required this.model,
    required this.color,
    required this.licensePlate,
    required this.brand,
    required this.year,
    required this.vehicleTypeId,
  });
}

/// Use case for updating an existing vehicle.
class UpdateVehicleUseCase {
  late final VehicleRepository _vehicleRepository = inject<VehicleRepository>();

  UpdateVehicleUseCase();

  /// Executes the update vehicle flow and returns a [Vehicle] object.
  ///
  /// Throws on failure.
  Future<Vehicle> execute(UpdateVehicleParams params) async {
    final request = UpdateVehicleRequest(
      model: params.model,
      color: params.color,
      licensePlate: params.licensePlate,
      brand: params.brand,
      year: params.year,
      vehicleTypeId: params.vehicleTypeId,
    );
    
    return await _vehicleRepository.updateVehicle(params.vehicleId, request);
  }
}
