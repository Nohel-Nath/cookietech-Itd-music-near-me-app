import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/booking.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/domain/repository/profile_repository.dart';
import 'package:music_near_me/app/domain/use_case/get_host_bookings_by_status_use_case.dart';

class ReservationsViewModel extends ViewModel {
  late final GetHostBookingsByStatusUseCase _getHostBookingsByStatusUseCase;
  late final ProfileRepository _profileRepository;

  // Separate paging states for upcoming and completed bookings
  late final PagingCommandState<Booking> upcomingBookingsCommand;
  late final PagingCommandState<Booking> completedBookingsCommand;

  Profile? get profile => _profileRepository.profile;

  ReservationsViewModel() {
    _getHostBookingsByStatusUseCase = inject<GetHostBookingsByStatusUseCase>();
    _profileRepository = inject<ProfileRepository>();
    _initializePagingStates();
  }

  void _initializePagingStates() {
    // Initialize upcoming bookings paging state
    upcomingBookingsCommand = createPagingCommandState<Booking>(
      pageLoader: (params) async {
        return await _getHostBookingsByStatusUseCase.execute(
          page: params.page,
          size: params.size,
          status: 'confirmed', // API expects 'confirmed' for upcoming bookings
        );
      },
    );

    // Initialize completed bookings paging state
    completedBookingsCommand = createPagingCommandState<Booking>(
      pageLoader: (params) async {
        return await _getHostBookingsByStatusUseCase.execute(
          page: params.page,
          size: params.size,
          status: 'completed', // API expects 'completed' for completed bookings
        );
      },
    );
  }

  /// Load upcoming bookings for the first time
  void loadUpcomingBookings() {
    upcomingBookingsCommand.execute();
  }

  /// Load completed bookings for the first time
  void loadCompletedBookings() {
    completedBookingsCommand.execute();
  }

  /// Refresh upcoming bookings
  void refreshUpcomingBookings() {
    upcomingBookingsCommand.refresh();
  }

  /// Refresh completed bookings
  void refreshCompletedBookings() {
    completedBookingsCommand.refresh();
  }

  /// Load next page of upcoming bookings
  void loadNextUpcomingPage() {
    upcomingBookingsCommand.executeNext();
  }

  /// Load next page of completed bookings
  void loadNextCompletedPage() {
    completedBookingsCommand.executeNext();
  }
}
