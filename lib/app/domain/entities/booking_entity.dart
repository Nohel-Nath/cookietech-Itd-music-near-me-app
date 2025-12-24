enum BookingStatus { ongoing, completed, cancelled }

class BookingEntity {
  final String imageUrl;
  final String category;
  final double rating;
  final String name;
  final String location;
  final double price;
  final BookingStatus status;
  final bool? cancellable;

  BookingEntity({
    required this.imageUrl,
    required this.category,
    required this.rating,
    required this.name,
    required this.location,
    required this.price,
    required this.status,
    this.cancellable,
  });
} 