import 'package:music_near_me/app/data/datasource/remote/base_datasource_impl.dart';
import 'package:music_near_me/app/data/datasource/remote/end_points.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/add_vehicle_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/get_vehicles_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/update_vehicle_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/add_vehicle_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/vehicle_response.dart';


abstract class VehicleRemoteDatasource {
  Future<VehiclesResponse> getVehicles(GetVehiclesRequest request);
  Future<AddVehicleResponse> addVehicle(AddVehicleRequest request);
  Future<AddVehicleResponse> updateVehicle(String vehicleId, UpdateVehicleRequest request);
}

class VehicleRemoteDatasourceImpl extends BaseDatasourceImpl implements VehicleRemoteDatasource {
  @override
  Future<VehiclesResponse> getVehicles(GetVehiclesRequest request) async {
    final queryParams = request.toQueryParameters();
    
    return await client.get<VehiclesResponse>(
      ApiRoutes.vehicles.getVehicles,
      queryParameters: queryParams,
      parser: (data) => VehiclesResponse.fromJson(data),
    );
  }

  @override
  Future<AddVehicleResponse> addVehicle(AddVehicleRequest request) async {
    return await client.post<AddVehicleResponse>(
      ApiRoutes.vehicles.addVehicle,
      data: request.toJson(),
      parser: (data) => AddVehicleResponse.fromJson(data),
    );
  }

  @override
  Future<AddVehicleResponse> updateVehicle(String vehicleId, UpdateVehicleRequest request) async {
    return await client.put<AddVehicleResponse>(
      ApiRoutes.vehicles.updateVehicle(vehicleId),
      data: request.toJson(),
      parser: (data) => AddVehicleResponse.fromJson(data),
    );
  }
}
