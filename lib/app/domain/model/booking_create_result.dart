import 'package:equatable/equatable.dart';

import 'package:music_near_me/app/domain/model/booking.dart';


class BookingCreateResult extends Equatable {
  final bool success;
  final String message;
  final Booking booking;

  const BookingCreateResult({
    required this.success,
    required this.message,
    required this.booking,
  });

  @override
  List<Object?> get props => [success, message, booking];

  @override
  String toString() {
    return 'BookingCreateResult(success: $success, message: $message, bookingId: ${booking.id})';
  }

  /// Check if the booking creation was successful
  bool get isSuccess => success;

  /// Check if the booking creation failed
  bool get isFailure => !success;

  /// Get the created booking (only valid if success is true)
  Booking get createdBooking => booking;

  BookingCreateResult copyWith({
    bool? success,
    String? message,
    Booking? booking,
  }) {
    return BookingCreateResult(
      success: success ?? this.success,
      message: message ?? this.message,
      booking: booking ?? this.booking,
    );
  }
}