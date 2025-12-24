import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/booking_data.dart';
import 'package:music_near_me/app/domain/model/booking_create_result.dart';
import 'package:music_near_me/app/domain/use_case/create_booking_use_case.dart';

class BookingSummaryViewModel extends ViewModel {
  late final CreateBookingUseCase _createBookingUseCase = inject<CreateBookingUseCase>();

  late final CommandState<BookingCreateResult> createBookingCommand = createCommandState<BookingCreateResult>(
    action: _createBooking,
  );

  BookingData? _bookingData;

  /// Set the booking data to be used for creating the booking
  void setBookingData(BookingData bookingData) {
    _bookingData = bookingData;
  }

  /// Create booking action method
  Future<BookingCreateResult> _createBooking() async {
    if (_bookingData == null) {
      throw Exception('Booking data not provided');
    }
    
    return await _createBookingUseCase.execute(_bookingData!);
  }

}