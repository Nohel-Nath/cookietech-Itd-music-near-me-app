
import 'package:music_near_me/app/data/datasource/remote/model/request/get_vehicles_request.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/vehicle.dart';
import 'package:music_near_me/app/domain/repository/vehicle_repository.dart';

/// Parameters required to fetch vehicles.
class GetVehiclesParams {
  final int page;
  final int size;

  const GetVehiclesParams({
    this.page = 1,
    this.size = 20,
  });
}

/// Use case for fetching vehicles with pagination.
class GetVehiclesUseCase {
  late final VehicleRepository _vehicleRepository = inject<VehicleRepository>();

  GetVehiclesUseCase();

  /// Executes the get vehicles flow and returns a list of [Vehicle] objects.
  ///
  /// Throws on failure.
  Future<List<Vehicle>> execute(GetVehiclesParams params) async {
    final request = GetVehiclesRequest(
      page: params.page,
      size: params.size,
    );
    
    return await _vehicleRepository.getVehicles(request);
  }
}
