import 'package:music_near_me/app/data/mappers/reference_response_mapper.dart';
import 'package:music_near_me/app/utlis/date_time_utils.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/vehicle_response.dart';
import 'package:music_near_me/app/domain/model/vehicle.dart';
import 'package:music_near_me/app/domain/model/vehicle_type.dart';

extension VehicleResponseMapper on VehicleResponse {
  Vehicle toDomain() {
    return Vehicle(
      id: id,
      model: model ?? '',
      color: color ?? '',
      licensePlate: licensePlate ?? '',
      brand: brand ?? '',
      year: year ?? '',
      userId: userId ?? '',
      vehicleTypeId: vehicleTypeId ?? '',

      createdAt: DateTimeutlis.utcStringToLocal(createdAt),
      updatedAt: DateTimeutlis.utcStringToLocalNullable(updatedAt),
      vehicleType: vehicleType?.toDomain() ?? VehicleType(id: id, name: '', category: VehicleCategory.lightCommercial),
    );
  }

}
