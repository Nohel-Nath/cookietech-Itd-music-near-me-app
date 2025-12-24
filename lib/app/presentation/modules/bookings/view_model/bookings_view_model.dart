
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/booking.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/domain/repository/profile_repository.dart';
import 'package:music_near_me/app/domain/use_case/get_my_bookings_use_case.dart';

class BookingsViewModel extends ViewModel {
  late final GetMyBookingsUseCase _getMyBookingsUseCase =
      inject<GetMyBookingsUseCase>();

  late final ProfileRepository _profileRepository = inject<ProfileRepository>();

  Profile? get profile => _profileRepository.profile;

  // Command states for different booking statuses
  late final PagingCommandState<Booking> upcomingBookingsCommand =
      createPagingCommandState<Booking>(pageLoader: _loadUpcomingBookingsPage);

  late final PagingCommandState<Booking> completedBookingsCommand =
      createPagingCommandState<Booking>(pageLoader: _loadCompletedBookingsPage);

  // Getters for easy access to booking lists
  List<Booking> get ongoingBookings => upcomingBookingsCommand.value;

  List<Booking> get completedBookings => completedBookingsCommand.value;

  /// Load ongoing bookings (pending and confirmed)
  Future<List<Booking>> _loadUpcomingBookingsPage(PagingParams params) async {
    final confirmedParams = GetMyBookingsParams(
      status: BookingStatus.confirmed,
      page: params.page,
      size: params.size,
    );

    final confirmedBookings = await _getMyBookingsUseCase.execute(
      confirmedParams,
    );

    return confirmedBookings;
  }

  /// Load completed bookings
  Future<List<Booking>> _loadCompletedBookingsPage(PagingParams params) async {
    final getParams = GetMyBookingsParams(
      status: BookingStatus.completed,
      page: params.page,
      size: params.size,
    );
    final bookings = await _getMyBookingsUseCase.execute(getParams);

    // Sort by end date (newest first)
    bookings.sort((a, b) => b.endDateTime.compareTo(a.endDateTime));

    return bookings;
  }
}
