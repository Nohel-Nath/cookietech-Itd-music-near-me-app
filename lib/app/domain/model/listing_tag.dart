import 'package:equatable/equatable.dart';

class ListingTag extends Equatable {
  final String id;
  final String name;

  const ListingTag({
    required this.id,
    required this.name,
  });

  @override
  List<Object?> get props => [id, name];

  @override
  String toString() {
    return 'Tag(id: $id, name: $name)';
  }
}
