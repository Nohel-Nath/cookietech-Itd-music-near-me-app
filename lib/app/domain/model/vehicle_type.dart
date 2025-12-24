import 'package:equatable/equatable.dart';

enum VehicleCategory {
  passenger,
  lightCommercial,
  twoWheeler,
  electric,
  specialty;

  /// Converts string representation to enum value
  static VehicleCategory fromString(String category) {
    switch (category) {
      case 'passenger':
        return VehicleCategory.passenger;
      case 'light_commercial':
        return VehicleCategory.lightCommercial;
      case 'two_wheeler':
        return VehicleCategory.twoWheeler;
      case 'electric':
        return VehicleCategory.electric;
      case 'specialty':
        return VehicleCategory.specialty;
      default:
        return VehicleCategory.passenger;
    }
  }

  /// Converts enum value to string representation
  String toApiString() {
    switch (this) {
      case VehicleCategory.passenger:
        return 'passenger';
      case VehicleCategory.lightCommercial:
        return 'light_commercial';
      case VehicleCategory.twoWheeler:
        return 'two_wheeler';
      case VehicleCategory.electric:
        return 'electric';
      case VehicleCategory.specialty:
        return 'specialty';
    }
  }
}

class VehicleType extends Equatable {
  final String id;
  final String name;
  final VehicleCategory category;

  const VehicleType({
    required this.id,
    required this.name,
    required this.category,
  });

  @override
  List<Object?> get props => [id, name, category];

  @override
  String toString() {
    return 'VehicleType(id: $id, name: $name, category: $category)';
  }
}
