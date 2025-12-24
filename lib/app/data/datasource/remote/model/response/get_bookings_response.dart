

import 'package:music_near_me/app/data/datasource/remote/model/response/booking_response.dart';




class GetBookingsResponse {
  final List<BookingResponse> bookings;
  final int total;
  final int page;
  final int size;
  final bool hasNext;
  final bool hasPrev;

  const GetBookingsResponse({
    required this.bookings,
    required this.total,
    required this.page,
    required this.size,
    required this.hasNext,
    required this.hasPrev,
  });

  factory GetBookingsResponse.fromJson(dynamic json) {
    return GetBookingsResponse(
      bookings: (json['bookings'] as List<dynamic>?)
              ?.map((listing) => BookingResponse.fromJson(listing))
              .toList() ??
          [],
      total: json['total'] as int? ?? 0,
      page: json['page'] as int? ?? 1,
      size: json['size'] as int? ?? 20,
      hasNext: json['has_next'] as bool? ?? false,
      hasPrev: json['has_prev'] as bool? ?? false,
    );
  }
}
