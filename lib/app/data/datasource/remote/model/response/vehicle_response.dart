import 'package:music_near_me/app/data/datasource/remote/model/response/vehicle_types_response.dart';

class VehicleResponse {
  final String id;
  final String? model;
  final String? color;
  final String? licensePlate;
  final String? brand;
  final String? year;
  final String? userId;
  final String? vehicleTypeId;
  final String? createdAt;
  final String? updatedAt;
  final VehicleTypeResponse? vehicleType;

  const VehicleResponse({
    required this.id,
    required this.model,
    required this.color,
    required this.licensePlate,
    required this.brand,
    required this.year,
    this.userId,
    this.vehicleTypeId,
    this.createdAt,
    this.updatedAt,
    this.vehicleType,
  });

  factory VehicleResponse.fromJson(Map<String, dynamic> json) {
    return VehicleResponse(
      id: json['id'] as String,
      model: json['model'] as String?,
      color: json['color'] as String?,
      licensePlate: json['license_plate'] as String?,
      brand: json['brand'] as String?,
      year: json['year'] as String?,
      userId: json['user_id'] as String?,
      vehicleTypeId: json['vehicle_type_id'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      vehicleType: json['vehicle_type'] != null ? VehicleTypeResponse.fromJson(json['vehicle_type'] as Map<String, dynamic>) : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'model': model,
        'color': color,
        'license_plate': licensePlate,
        'brand': brand,
        'year': year,
        'user_id': userId,
        'vehicle_type_id': vehicleTypeId,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'vehicle_type': vehicleType?.toJson(),
      };
}

class VehiclesResponse {
  final List<VehicleResponse> vehicles;
  final int total;
  final int page;
  final int size;

  const VehiclesResponse({
    required this.vehicles,
    required this.total,
    required this.page,
    required this.size,
  });

  factory VehiclesResponse.fromJson(dynamic json) {
    return VehiclesResponse(
      vehicles: (json['vehicles'] as List<dynamic>)
          .map((item) => VehicleResponse.fromJson(item as Map<String, dynamic>))
          .toList(),
      total: json['total'] as int,
      page: json['page'] as int,
      size: json['size'] as int,
    );
  }

  Map<String, dynamic> toJson() => {
        'vehicles': vehicles.map((vehicle) => vehicle.toJson()).toList(),
        'total': total,
        'page': page,
        'size': size,
      };
}
