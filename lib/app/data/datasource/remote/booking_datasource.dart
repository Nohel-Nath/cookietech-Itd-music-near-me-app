
import 'package:music_near_me/app/data/datasource/remote/base_datasource_impl.dart';
import 'package:music_near_me/app/data/datasource/remote/end_points.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/booking_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/booking_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/booking_reviews_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/create_booking_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/get_bookings_response.dart';
import 'package:music_near_me/app/domain/model/profile.dart';



abstract class BookingRemoteDatasource {
  /// Create a new booking
  ///
  /// Returns [CreateBookingResponse] containing booking details and creation status
  /// Throws [NetworkException] if request fails
  Future<CreateBookingResponse> createBooking(BookingRequest request);

  Future<GetBookingsResponse> getMyBookings({required int page,required int size,required String status});

  /// Get host bookings (bookings for host's listings)
  ///
  /// Returns [GetBookingsResponse] containing paginated host bookings
  /// Throws [NetworkException] if request fails
  Future<GetBookingsResponse> getHostBookings({required int page,required int size});

  /// Get host bookings with status filter (bookings for host's listings)
  ///
  /// Returns [GetBookingsResponse] containing paginated host bookings filtered by status
  /// Throws [NetworkException] if request fails
  Future<GetBookingsResponse> getHostBookingsByStatus({required int page,required int size, required String status});

  /// Get today's bookings
  ///
  /// Returns [GetBookingsResponse] containing today's bookings
  /// Throws [NetworkException] if request fails
  Future<GetBookingsResponse> getTodayBookings({required int page, required int size});

  /// Get booking details
  ///
  /// Returns [BookingResponse] containing booking details
  /// Throws [NetworkException] if request fails
  Future<BookingResponse> getBookingDetails(String bookingId);

  /// Download booking invoice
  ///
  /// Returns [List<int>] containing PDF bytes
  /// Throws [NetworkException] if request fails
  Future<List<int>> downloadInvoice(String bookingId);

  /// Complete a booking
  ///
  /// Returns [BookingResponse] containing updated booking details
  /// Throws [NetworkException] if request fails
  Future<BookingResponse> completeBooking(String bookingId);

  /// Get booking reviews
  ///
  /// Returns [BookingReviewsResponse] containing booking reviews and metadata
  /// Throws [NetworkException] if request fails
  Future<BookingReviewsResponse> getBookingReviews(String bookingId, String userRole);
}

class BookingRemoteDatasourceImpl extends BaseDatasourceImpl implements BookingRemoteDatasource {
  @override
  Future<CreateBookingResponse> createBooking(BookingRequest request) async {
    return await client.post<CreateBookingResponse>(
      ApiRoutes.bookings.createBooking,
      data: request.toJson(),
      parser: (data) => CreateBookingResponse.fromJson(data),
    );
  }

  @override
  Future<GetBookingsResponse> getMyBookings({required int page,required int size,required String status}) async{
    return await client.get<GetBookingsResponse>(
      ApiRoutes.bookings.getMyBookings,
      queryParameters: {
        'page':'$page',
        'size':'$size',
        'user_role':UserRole.driver.name,
        'booking_status':status,
      },
      parser: (data) => GetBookingsResponse.fromJson(data),
    );
  }

  @Deprecated('not needed anymore')
  @override
  Future<GetBookingsResponse> getHostBookings({required int page,required int size}) async{
    return await client.get<GetBookingsResponse>(
      ApiRoutes.bookings.getHostBookings,
      queryParameters: {
        'page':'$page',
        'size':'$size',
      },
      parser: (data) => GetBookingsResponse.fromJson(data),
    );
  }

  // TODO we can call one function for both host and driver
  @override
  Future<GetBookingsResponse> getHostBookingsByStatus({required int page,required int size, required String status}) async{
    return await client.get<GetBookingsResponse>(
      ApiRoutes.bookings.getMyBookings,
      queryParameters: {
        'page':'$page',
        'size':'$size',
        'user_role':UserRole.host.name,
        'booking_status': status,
      },
      parser: (data) => GetBookingsResponse.fromJson(data),
    );
  }

  @override
  Future<GetBookingsResponse> getTodayBookings({required int page, required int size}) async {
    return await client.get<GetBookingsResponse>(
      ApiRoutes.bookings.getTodayBookings,
      queryParameters: {
        'page': '$page',
        'size': '$size',
      },
      parser: (data) => GetBookingsResponse.fromJson(data as Map<String, dynamic>),
    );
  }

  @override
  Future<BookingResponse> getBookingDetails(String bookingId) async {
    return await client.get<BookingResponse>(
      ApiRoutes.bookings.getBookingDetails(bookingId),
      parser: (data) => BookingResponse.fromJson(data),
    );
  }

  @override
  Future<List<int>> downloadInvoice(String bookingId) async {
    return await client.downloadFile(
      ApiRoutes.bookings.getInvoice(bookingId),
    );
  }

  @override
  Future<BookingResponse> completeBooking(String bookingId) async {
    return await client.patch<BookingResponse>(
      ApiRoutes.bookings.completeBooking(bookingId),
      parser: (data) => BookingResponse.fromJson(data),
    );
  }

  @override
  Future<BookingReviewsResponse> getBookingReviews(String bookingId, String userRole) async {
    return await client.get<BookingReviewsResponse>(
      ApiRoutes.bookings.getBookingReviews(bookingId),
      queryParameters: {
        'user_role': userRole,
      },
      parser: (data) => BookingReviewsResponse.fromJson(data),
    );
  }
}