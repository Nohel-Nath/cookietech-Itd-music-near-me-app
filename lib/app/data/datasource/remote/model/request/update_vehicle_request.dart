class UpdateVehicleRequest {
  final String model;
  final String color;
  final String licensePlate;
  final String brand;
  final String year;
  final String vehicleTypeId;

  const UpdateVehicleRequest({
    required this.model,
    required this.color,
    required this.licensePlate,
    required this.brand,
    required this.year,
    required this.vehicleTypeId,
  });

  Map<String, dynamic> toJson() {
    return {
      'model': model,
      'color': color,
      'license_plate': licensePlate,
      'brand': brand,
      'year': year,
      'vehicle_type_id': vehicleTypeId,
    };
  }
}
