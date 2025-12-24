class ParkingEntity {
  final String imageUrl;
  final double rating;
  final bool isFavorite;
  final String category;
  final String description;
  final String name;
  final double price;
  final String duration;
  final int spots;
  final String? location;
  final String availableHours;

  ParkingEntity({
    required this.imageUrl,
    required this.rating,
    required this.isFavorite,
    required this.category,
    this.description = 'test',
    required this.name,
    required this.price,
    required this.duration,
    required this.spots,
    this.location,
    required this.availableHours,
  });
}
