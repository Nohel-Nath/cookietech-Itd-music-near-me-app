class VehicleTypeResponse {
  final String id;
  final String name;
  final String category;

  VehicleTypeResponse({
    required this.id,
    required this.name,
    required this.category,
  });

  factory VehicleTypeResponse.fromJson(Map<String, dynamic> json) {
    return VehicleTypeResponse(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'category': category,
  };
}

class VehicleTypesResponse {
  final List<VehicleTypeResponse> vehicleTypes;

  VehicleTypesResponse({
    required this.vehicleTypes,
  });

  factory VehicleTypesResponse.fromJson(dynamic json) {
    final jsonList = json as List<dynamic>;
    return VehicleTypesResponse(
      vehicleTypes: jsonList
          .map((item) => VehicleTypeResponse.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }

  List<Map<String, dynamic>> toJson() {
    return vehicleTypes.map((vehicleType) => vehicleType.toJson()).toList();
  }
}
