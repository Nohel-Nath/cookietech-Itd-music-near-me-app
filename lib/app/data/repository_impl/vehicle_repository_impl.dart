
import 'package:music_near_me/app/data/datasource/remote/model/request/get_vehicles_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/add_vehicle_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/update_vehicle_request.dart';
import 'package:music_near_me/app/data/datasource/remote/vehicle_remote_datasource.dart';
import 'package:music_near_me/app/data/mappers/vehicle_response_mapper.dart';
import 'package:music_near_me/app/domain/model/vehicle.dart';
import 'package:music_near_me/app/domain/repository/vehicle_repository.dart';


class VehicleRepositoryImpl implements VehicleRepository {
  final VehicleRemoteDatasource _vehicleRemoteDatasource;

  VehicleRepositoryImpl(this._vehicleRemoteDatasource);

  @override
  Future<List<Vehicle>> getVehicles(GetVehiclesRequest request) async {
    final response = await _vehicleRemoteDatasource.getVehicles(request);
    return response.vehicles.map((vehicle) => vehicle.toDomain()).toList();
  }

  @override
  Future<Vehicle> addVehicle(AddVehicleRequest request) async {
    final response = await _vehicleRemoteDatasource.addVehicle(request);
    return response.vehicle.toDomain();
  }

  @override
  Future<Vehicle> updateVehicle(String vehicleId, UpdateVehicleRequest request) async {
    final response = await _vehicleRemoteDatasource.updateVehicle(vehicleId, request);
    return response.vehicle.toDomain();
  }
}
