import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/presentation/modules/driver_home/models/booking_time.dart';

class BookingTimeViewModel extends ViewModel {
  // Single state for all booking time data
  late final MutableState<BookingTime> _bookingTimeState = createMutableState<BookingTime>(
    initialValue: const BookingTime.empty(),
  );
  DataState<BookingTime> get bookingTimeState => _bookingTimeState;

  BookingTimeViewModel() {
    _setInitialBookingTimes();
  }

  // Convenience getters for individual values
  BookingTime get bookingTime => _bookingTimeState.value;
  DateTime? get startDateTime => _bookingTimeState.value.startDateTime;
  DateTime? get endDateTime => _bookingTimeState.value.endDateTime;

  // Command state for updating booking times
  late final CommandState<void> updateBookingTimesCommand = createCommandState<void>(
    action: _updateBookingTimes,
  );

  /// Updates the booking times with DateTime values
  void updateBookingTimes(
    DateTime startDateTime,
    DateTime endDateTime,
  ) {
    _bookingTimeState.value = _bookingTimeState.value.copyWith(
      startDateTime: startDateTime,
      endDateTime: endDateTime,
    );
  }

  Future<void> _updateBookingTimes() async {
    // This method is no longer needed since we update directly
    // Keeping it for compatibility with CommandState
  }

  /// Clears all booking time selections
  void clearBookingTimes() {
    _bookingTimeState.value = const BookingTime.empty();
  }

  /// Sets initial booking times based on current time
  void _setInitialBookingTimes() {
    final now = DateTime.now();
    
    // Set start date time: today next hour (12:00 if current hour is 10:00-10:59)
    final startDateTime = _getNextHourDateTime(now);
    
    // Set end date time: today + two hours from start time
    final endDateTime = startDateTime.add(const Duration(hours: 2));
    
    _bookingTimeState.value = BookingTime(
      startDateTime: startDateTime,
      endDateTime: endDateTime,
    );
  }

  /// Gets the next hour DateTime with specific logic
  DateTime _getNextHourDateTime(DateTime now) {
    final currentHour = now.hour;
    
    // If current hour is between 10:00 to 10:59, set start time to 12:00
    if (currentHour >= 10 && currentHour <= 10) {
      return DateTime(now.year, now.month, now.day, 12, 0);
    }
    
    // For other hours, set to next hour
    final nextHour = currentHour + 1;
    
    // If next hour is 24, move to next day at 00:00
    if (nextHour >= 24) {
      final nextDay = now.add(const Duration(days: 1));
      return DateTime(nextDay.year, nextDay.month, nextDay.day, 0, 0);
    }
    
    return DateTime(now.year, now.month, now.day, nextHour, 0);
  }
}
