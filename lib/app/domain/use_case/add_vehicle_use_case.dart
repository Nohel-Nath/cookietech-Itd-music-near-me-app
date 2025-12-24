  
import 'package:music_near_me/app/data/datasource/remote/model/request/add_vehicle_request.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/vehicle.dart';
import 'package:music_near_me/app/domain/repository/vehicle_repository.dart';



/// Parameters required to add a vehicle.
class AddVehicleParams {
  final String model;
  final String color;
  final String licensePlate;
  final String brand;
  final String year;
  final String vehicleTypeId;

  const AddVehicleParams({
    required this.model,
    required this.color,
    required this.licensePlate,
    required this.brand,
    required this.year,
    required this.vehicleTypeId,
  });
}

/// Use case for adding a new vehicle.
class AddVehicleUseCase {
  late final VehicleRepository _vehicleRepository = inject<VehicleRepository>();

  AddVehicleUseCase();

  /// Executes the add vehicle flow and returns a [Vehicle] object.
  ///
  /// Throws on failure.
  Future<Vehicle> execute(AddVehicleParams params) async {
    final request = AddVehicleRequest(
      model: params.model,
      color: params.color,
      licensePlate: params.licensePlate,
      brand: params.brand,
      year: params.year,
      vehicleTypeId: params.vehicleTypeId,
    );
    
    return await _vehicleRepository.addVehicle(request);
  }
}
