import 'package:music_near_me/app/data/datasource/remote/booking_datasource.dart';
import 'package:music_near_me/app/data/mappers/booking_request_mapper.dart';
import 'package:music_near_me/app/data/mappers/booking_response_mapper.dart';
import 'package:music_near_me/app/data/mappers/get_bookings_response_mapper.dart';
import 'package:music_near_me/app/data/mappers/booking_reviews_response_mapper.dart';
import 'package:music_near_me/app/domain/model/booking.dart';
import 'package:music_near_me/app/domain/model/booking_data.dart';
import 'package:music_near_me/app/domain/model/booking_create_result.dart';
import 'package:music_near_me/app/domain/model/booking_review.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/domain/repository/booking_repository.dart';


class BookingRepositoryImpl implements BookingRepository {
  final BookingRemoteDatasource _remoteDatasource;

  BookingRepositoryImpl(this._remoteDatasource);

  @override
  Future<BookingCreateResult> createBooking(BookingData bookingData) async {
    // Convert domain model to request DTO
    final request = bookingData.toBookingRequestDto();
    
    // Make API call
    final response = await _remoteDatasource.createBooking(request);
    
    // Convert response DTO to domain model
    return response.toBookingCreateResult();
  }

  @override
  Future<List<Booking>> getMyBookings({required int page,required int size,required BookingStatus status}) {
    return _remoteDatasource.getMyBookings(page: page, size: size, status: status.name).then((value) => value.toBookings());
  }

  @override
  Future<List<Booking>> getHostBookings({required int page,required int size}) {
    return _remoteDatasource.getHostBookings(page: page, size: size).then((value) => value.toBookings());
  }

  @override
  Future<List<Booking>> getHostBookingsByStatus({required int page,required int size, required String status}) {
    return _remoteDatasource.getHostBookingsByStatus(page: page, size: size, status: status).then((value) => value.toBookings());
  }

  @override
  Future<Booking> completeBooking(String bookingId) async {
    final response = await _remoteDatasource.completeBooking(bookingId);
    return response.toBooking();
  }

  @override
  Future<List<Booking>> getTodayBookings({required int page, required int size}) {
    return _remoteDatasource.getTodayBookings(page: page, size: size).then((value) => value.toBookings());
  }

  @override
  Future<Booking> getBookingDetails(String bookingId) async {
    final response = await _remoteDatasource.getBookingDetails(bookingId);
    return response.toBooking();
  }

  @override
  Future<List<int>> downloadInvoice(String bookingId) async {
    return await _remoteDatasource.downloadInvoice(bookingId);
  }

  @override
  Future<BookingReviews> getBookingReviews(String bookingId, UserRole userRole) async {
    final response = await _remoteDatasource.getBookingReviews(bookingId, userRole.name);
    return response.toBookingReviews();
  }
}