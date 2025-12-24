
import 'package:music_near_me/app/data/datasource/remote/model/response/get_bookings_response.dart';
import 'package:music_near_me/app/data/mappers/booking_response_mapper.dart';
import 'package:music_near_me/app/domain/model/booking.dart';
  


extension GetBookingsResponseMapper on GetBookingsResponse {
  /// Maps a [GetBookingsResponse] (DTO) to a List of Domain [Booking] entities.
  /// 
  /// This follows the pattern used by other repositories in the app where
  /// pagination metadata is handled at the use case or repository level,
  /// and the domain layer works with simple lists.
  List<Booking> toBookings() {
    return bookings.map((bookingResponse) => bookingResponse.toBooking()).toList();
  }
}