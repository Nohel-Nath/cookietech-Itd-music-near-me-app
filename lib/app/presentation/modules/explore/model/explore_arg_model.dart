import 'package:music_near_me/app/domain/entities/place_entity.dart';
import 'package:music_near_me/app/presentation/modules/driver_home/models/booking_time.dart';

class ExploreArgModel {
  final BookingTime? bookingTime;
  final PlaceEntity? userLocation;

  const ExploreArgModel({
    this.bookingTime,
    this.userLocation,
  });

  /// Creates a copy with updated values
  ExploreArgModel copyWith({
    BookingTime? bookingTime,
    PlaceEntity? userLocation,
  }) {
    return ExploreArgModel(
      bookingTime: bookingTime ?? this.bookingTime,
      userLocation: userLocation ?? this.userLocation,
    );
  }

  @override
  String toString() {
    return 'ExploreArgModel(bookingTime: $bookingTime, userLocation: $userLocation)';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ExploreArgModel &&
          runtimeType == other.runtimeType &&
          bookingTime == other.bookingTime &&
          userLocation == other.userLocation;

  @override
  int get hashCode => bookingTime.hashCode ^ userLocation.hashCode;
}