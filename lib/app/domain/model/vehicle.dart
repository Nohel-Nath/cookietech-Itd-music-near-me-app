import 'package:music_near_me/app/domain/model/vehicle_type.dart';
import 'package:equatable/equatable.dart';

class Vehicle extends Equatable {
  final String id;
  final String model;
  final String color;
  final String licensePlate;
  final String brand;
  final String year;
  final String userId;
  final String vehicleTypeId;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final VehicleType vehicleType;

  String get displayName => '$brand $model ($year)';

  const Vehicle({
    required this.id,
    required this.model,
    required this.color,
    required this.licensePlate,
    required this.brand,
    required this.year,
    required this.userId,
    required this.vehicleTypeId,
    required this.createdAt,
    this.updatedAt,
    required this.vehicleType,
  });

  @override
  List<Object?> get props => [
        id,
        model,
        color,
        licensePlate,
        brand,
        year,
        userId,
        vehicleTypeId,
        createdAt,
        updatedAt,
        vehicleType,
      ];
}
