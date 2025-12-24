import 'package:music_near_me/app/data/datasource/remote/model/response/booking_response.dart';


class CreateBookingResponse {
  final bool success;
  final String message;
  final BookingResponse booking;

  const CreateBookingResponse({
    required this.success,
    required this.message,
    required this.booking,
  });

  factory CreateBookingResponse.fromJson(dynamic json) {
    return CreateBookingResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      booking: BookingResponse.fromJson(json['booking']),
    );
  }


  @override
  String toString() {
    return 'CreateBookingResponse(success: $success, message: $message, bookingId: ${booking.id})';
  }
}