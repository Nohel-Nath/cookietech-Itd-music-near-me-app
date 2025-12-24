import 'package:music_near_me/app/data/datasource/remote/model/response/booking_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/create_booking_response.dart';
import 'package:music_near_me/app/domain/model/booking.dart';
import 'package:music_near_me/app/domain/model/booking_create_result.dart';
import 'package:music_near_me/app/utlis/date_time_utils.dart';
import 'package:music_near_me/app/data/mappers/listing_response_mapper.dart';

extension BookingResponseMapper on BookingResponse {
  /// Maps a [BookingResponse] (DTO) to the Domain [Booking] entity.
  Booking toBooking() {
    return Booking(
      listingId: listingId ?? '',
      vehicleId: vehicleId ?? '',

      startDateTime: DateTimeutlis.utcStringToLocal(startDatetime),
      endDateTime: DateTimeutlis.utcStringToLocal(endDatetime),

      hostNotes: hostNotes,
      id: id ?? '',
      renterId: renterId ?? '',
      durationHours: durationHours ?? 0.0,
      bookingType: bookingType ?? '',
      bookingTypeRate: bookingTypeRate ?? 0.0,
      hostPayableAmount: hostPayableAmount ?? 0.0,
      hostServiceFee: hostServiceFee ?? 0.0,
      driverServiceFee: driverServiceFee ?? 0.0,
      additionalTax: additionalTax ?? 0.0,
      totalAmount: totalAmount ?? 0.0,
      status: _parseBookingStatus(status ?? ''),
      vehicleLicensePlate: vehicleLicensePlate ?? '',
      vehicleBrand: vehicleBrand ?? '',
      vehicleModel: vehicleModel ?? '',
      vehicleColor: vehicleColor ?? '',
      cancelledAt: DateTimeutlis.utcStringToLocalNullable(cancelledAt),
      cancellationType: cancellationType != null
          ? _parseCancellationType(cancellationType ?? '')
          : null,
      cancellationReason: cancellationReason,
      isExtended: isExtended ?? false,
      createdAt: DateTimeutlis.utcStringToLocalNullable(createdAt),
      updatedAt: DateTimeutlis.utcStringToLocalNullable(updatedAt),
      confirmedAt: DateTimeutlis.utcStringToLocalNullable(confirmedAt),
      listing: listing?.toDomain(),
    );
  }

  /// Maps string status to BookingStatus enum
  BookingStatus _parseBookingStatus(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return BookingStatus.pending;
      case 'confirmed':
        return BookingStatus.confirmed;
      case 'cancelled':
        return BookingStatus.cancelled;
      case 'completed':
        return BookingStatus.completed;
      case 'no_show':
        return BookingStatus.noShow;
      default:
        return BookingStatus.pending;
    }
  }

  /// Maps string cancellation type to CancellationType enum
  CancellationType _parseCancellationType(String type) {
    switch (type.toLowerCase()) {
      case 'renter_cancelled':
        return CancellationType.renterCancelled;
      case 'host_cancelled':
        return CancellationType.hostCancelled;
      case 'system_cancelled':
        return CancellationType.systemCancelled;
      default:
        return CancellationType.renterCancelled;
    }
  }
}

extension CreateBookingResponseMapper on CreateBookingResponse {
  /// Maps a [CreateBookingResponse] (DTO) to the Domain [BookingCreateResult] entity.
  BookingCreateResult toBookingCreateResult() {
    return BookingCreateResult(
      success: success,
      message: message,
      booking: booking.toBooking(),
    );
  }
}
