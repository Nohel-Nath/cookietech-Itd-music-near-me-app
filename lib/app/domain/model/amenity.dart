
import 'package:music_near_me/app/domain/model/amenity_icon.dart';
import 'package:equatable/equatable.dart';

class Amenity extends Equatable {
  final String id;
  final String name;
  final AmenityIcon icon;

  const Amenity({
    required this.id,
    required this.name,
    required this.icon,
  });

  @override
  List<Object?> get props => [id, name, icon];

  @override
  String toString() {
    return 'Amenity(id: $id, name: $name, icon: $icon)';
  }
}
