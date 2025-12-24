import 'package:music_near_me/app/data/datasource/remote/model/request/get_vehicles_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/add_vehicle_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/update_vehicle_request.dart';
import 'package:music_near_me/app/domain/model/vehicle.dart';

abstract class VehicleRepository {
  Future<List<Vehicle>> getVehicles(GetVehiclesRequest request);

  Future<Vehicle> addVehicle(AddVehicleRequest request);

  Future<Vehicle> updateVehicle(String vehicleId, UpdateVehicleRequest request);
}
