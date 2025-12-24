
import 'package:music_near_me/app/domain/model/calculate_price.dart';
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/domain/model/payment_method.dart';
import 'package:music_near_me/app/domain/model/vehicle.dart';
import 'package:equatable/equatable.dart';

class BookingData extends Equatable {
  final Listing listing;
  final Vehicle? vehicle;
  final DateTime startDateTime;
  final DateTime endDateTime;
  final String? hostNotes;
  final CalculatePrice price;
  final String? specialInstructions;
  final PaymentMethod? paymentMethod;

  const BookingData({
    required this.listing,
    this.vehicle,
    required this.startDateTime,
    required this.endDateTime,
    this.hostNotes,
    required this.price,
    this.specialInstructions,
    this.paymentMethod
  });

  @override
  List<Object?> get props => [
        listing,
        vehicle,
        startDateTime,
        endDateTime,
        hostNotes,
        price,
        specialInstructions,
      ];

  @override
  String toString() {
    return 'BookingRequest(listing: $listing, vehicle: $vehicle, startDateTime: $startDateTime, endDateTime: $endDateTime)';
  }

  /// Get duration in hours between start and end DateTime
  double get durationInHours {
    return endDateTime.difference(startDateTime).inMinutes / 60.0;
  }

  /// Get duration in minutes between start and end DateTime
  int get durationInMinutes {
    return endDateTime.difference(startDateTime).inMinutes;
  }

  /// Check if the booking is for the same day
  bool get isSameDay {
    return startDateTime.year == endDateTime.year &&
           startDateTime.month == endDateTime.month &&
           startDateTime.day == endDateTime.day;
  }

  /// Get formatted duration string
  String get formattedDuration {
    final hours = durationInHours;
    if (hours < 1) {
      return '$durationInMinutes minutes';
    } else if (hours == hours.toInt()) {
      final hourCount = hours.toInt();
      return '$hourCount hour${hourCount == 1 ? '' : 's'}';
    } else {
      final wholeHours = hours.toInt();
      final remainingMinutes = (hours - wholeHours) * 60;
      if (remainingMinutes == 0) {
        return '$wholeHours hour${wholeHours == 1 ? '' : 's'}';
      } else {
        return '${wholeHours}h ${remainingMinutes.toInt()}m';
      }
    }
  }

  /// Create a copy of this object with updated values
  BookingData copyWith({
    Listing? listing,
    Vehicle? vehicle,
    DateTime? startDateTime,
    DateTime? endDateTime,
    String? hostNotes,
    CalculatePrice? price,
    String? specialInstructions,
    PaymentMethod? paymentMethod,
  }) {
    return BookingData(
      listing: listing ?? this.listing,
      vehicle: vehicle ?? this.vehicle,
      startDateTime: startDateTime ?? this.startDateTime,
      endDateTime: endDateTime ?? this.endDateTime,
      hostNotes: hostNotes ?? this.hostNotes,
      price: price ?? this.price,
      specialInstructions: specialInstructions ?? this.specialInstructions,
      paymentMethod: paymentMethod ?? this.paymentMethod,
    );
  }
}