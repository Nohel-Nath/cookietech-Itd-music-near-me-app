  
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/domain/model/booking.dart';
import 'package:music_near_me/app/domain/model/earnings.dart';
import 'package:music_near_me/app/domain/use_case/get_profile_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_today_bookings_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_host_earnings_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_dashboard_stats_use_case.dart';
import 'package:music_near_me/app/domain/use_case/switch_role_use_case.dart';
import 'package:music_near_me/app/domain/model/dashboard_stats.dart';

class HostHomeViewModel extends ViewModel {
  late final GetProfileUseCase _getProfileUseCase = inject<GetProfileUseCase>();
  late final GetTodayBookingsUseCase _getTodayBookingsUseCase = inject<GetTodayBookingsUseCase>();
  late final GetHostEarningsUseCase _getHostEarningsUseCase = inject<GetHostEarningsUseCase>();
  late final GetDashboardStatsUseCase _getDashboardStatsUseCase = inject<GetDashboardStatsUseCase>();
  late final SwitchRoleUseCase _switchRoleUseCase = inject<SwitchRoleUseCase>();

  // Profile state for user information
  late final CommandState<Profile> loadProfileCommand = createCommandState<Profile>(
    action: _loadProfile,
  );


  // Today's bookings state
  late final CommandState<List<Booking>> loadTodayBookingsCommand = createCommandState<List<Booking>>(
    action: _loadTodayBookings,
  );

  // Earnings state for last 7 days
  late final CommandState<Earnings> loadEarningsCommand = createCommandState<Earnings>(
    action: _loadEarnings,
  );

  // Dashboard stats state
  late final CommandState<DashboardStats> loadDashboardStatsCommand = createCommandState<DashboardStats>(
    action: _loadDashboardStats,
  );

  // Switch role command
  late final CommandState<UserRole> switchRoleCommand = createCommandState(
    action: _switchRole,
  );

  // Profile getter
  Profile? get profile => loadProfileCommand.value;


  // Today's bookings getter
  List<Booking> get todayBookings => loadTodayBookingsCommand.value ?? [];

  // Earnings getter
  Earnings? get earnings => loadEarningsCommand.value;

  // Dashboard stats getter
  DashboardStats? get dashboardStats => loadDashboardStatsCommand.value;

  // Initialize the ViewModel
  HostHomeViewModel() {
    _init();
  }

  void _init() {
    // Load profile, listings, today's bookings, earnings, and dashboard stats when ViewModel is created
    loadProfileCommand.executeOnce();
    loadTodayBookingsCommand.executeOnce();
    loadEarningsCommand.executeOnce();
    loadDashboardStatsCommand.executeOnce();
  }

  /// Loads the user profile
  Future<Profile> _loadProfile() async {
    return await _getProfileUseCase.execute();
  }

  /// Loads today's bookings
  Future<List<Booking>> _loadTodayBookings() async {
    return await _getTodayBookingsUseCase.execute(page: 1, size: 100);
  }

  /// Loads earnings data for last 7 days
  Future<Earnings> _loadEarnings() async {
    return await _getHostEarningsUseCase.execute();
  }

  /// Loads dashboard statistics
  Future<DashboardStats> _loadDashboardStats() async {
    return await _getDashboardStatsUseCase.execute();
  }

  /// Refresh all data
  Future<void> refreshData() async {
    await Future.wait([
      loadProfileCommand.execute(),
      loadTodayBookingsCommand.execute(),
      loadEarningsCommand.execute(),
      loadDashboardStatsCommand.execute(),
    ]);
  }

  /// Get display name for welcome message
  String getDisplayName() {
    if (profile == null) return 'Guest';
    final full = profile!.name.trim();
    if (full.isEmpty) {
      // Extract first name from email if full name is empty
      final emailParts = profile!.email.split('@');
      return emailParts.isNotEmpty ? emailParts.first : 'Guest';
    }
    // Extract first name only
    final nameParts = full.split(' ');
    return nameParts.isNotEmpty ? nameParts.first : 'Guest';
  }

  /// Get booking message based on profile data
  String getBookingMessage() {
    if (profile == null) return 'You have no bookings today';
    final count = profile!.bookingCount;
    if (count == 0) {
      return 'You have no bookings today';
    } else if (count == 1) {
      return 'You have 1 booking today';
    } else {
      return 'You have $count bookings today';
    }
  }


  /// Get stats item data from API
  Map<String, dynamic> getStatsItem(String key) {
    final stats = dashboardStats;
    if (stats == null) {
      // Return loading/default state
      return {
        'title': _getStatTitle(key),
        'value': '0',
        'delta': '0%',
        'deltaUp': true,
      };
    }

    switch (key) {
      case 'totalBookings':
        return {
          'title': 'Total Bookings',
          'value': stats.totalBookings.toString(),
          'delta': '+2.5%', // TODO: Calculate from historical data
          'deltaUp': true,
        };
      case 'completedBookings':
        return {
          'title': 'Completed Bookings',
          'value': stats.completedBookings.toString(),
          'delta': stats.formattedCompletionRate,
          'deltaUp': stats.completionRate > 50,
        };
      case 'totalEarnings':
        return {
          'title': 'Total Earnings',
          'value': stats.formattedTotalEarnings,
          'delta': '+5.2%', // TODO: Calculate from historical data
          'deltaUp': true,
        };
      case 'activeListings':
        return {
          'title': 'Active Listings',
          'value': stats.activeListings.toString(),
          'delta': stats.formattedActiveListingsRate,
          'deltaUp': stats.activeListingsRate > 80,
        };
      default:
        return {
          'title': 'Unknown',
          'value': '0',
          'delta': '0%',
          'deltaUp': true,
        };
    }
  }

  /// Get stat title for loading states
  String _getStatTitle(String key) {
    switch (key) {
      case 'totalBookings':
        return 'Total Bookings';
      case 'completedBookings':
        return 'Completed Bookings';
      case 'totalEarnings':
        return 'Total Earnings';
      case 'activeListings':
        return 'Active Listings';
      default:
        return 'Unknown';
    }
  }

  Future<UserRole> _switchRole() {
    return _switchRoleUseCase.call();
  }
} 