import 'package:music_near_me/app/domain/model/booking_data.dart' as domain;
import 'package:music_near_me/app/data/datasource/remote/model/request/booking_request.dart' as data;
import 'package:music_near_me/app/utlis/date_time_utils.dart';

  

extension BookingRequestMapper on domain.BookingData {
  /// Maps a domain [BookingRequest] to a data layer [BookingRequest] (DTO).
  data.BookingRequest toBookingRequestDto() {
    return data.BookingRequest(
      listingId: listing.id,
      vehicleId: vehicle!.id,

      startDatetime: DateTimeutlis.localToUtcString(startDateTime),
      endDatetime: DateTimeutlis.localToUtcString(endDateTime),
  
      hostNotes: hostNotes,
      pricingToken: price.pricingToken,
      expectedTotal: price.totalAmount,
      specialInstructions: specialInstructions,
      paymentMethodId: paymentMethod!.id
    );
  }
}
