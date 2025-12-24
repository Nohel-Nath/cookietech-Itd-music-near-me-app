
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/messaging/room.dart';
import 'package:music_near_me/app/domain/use_case/messaging/get_my_rooms_use_case.dart';
import 'package:music_near_me/app/utlis/log.dart';

class MessagingListViewModel extends ViewModel {
  late final GetMyRoomsUseCase _getMyRoomsUseCase = inject();

  // Rooms state
  late final MutableState<List<Room>> _roomsState = createMutableState<List<Room>>(
    initialValue: <Room>[],
  );
  DataState<List<Room>> get roomsState => _roomsState;

  // Loading state
  late final MutableState<bool> _isLoadingState = createMutableState<bool>(
    initialValue: false,
  );
  DataState<bool> get isLoadingState => _isLoadingState;

  // Error state
  late final MutableState<String?> _errorState = createMutableState<String?>(
    initialValue: null,
  );
  DataState<String?> get errorState => _errorState;

  // Getters
  List<Room> get rooms => _roomsState.value;
  bool get isLoading => _isLoadingState.value;
  String? get error => _errorState.value;

  /// Initialize the messaging list for a user
  void initialize(String userId) {
    Log.info('Initializing messaging list for user: $userId');
    _loadRooms(userId);
  }

  /// Load rooms for the current user
  void _loadRooms(String userId) {
    _isLoadingState.value = true;
    _errorState.value = null;

    try {
      _getMyRoomsUseCase.call(userId).listen(
        (rooms) {
          _roomsState.value = rooms;
          _isLoadingState.value = false;
          Log.info('Loaded ${rooms.length} rooms');
        },
        onError: (Object error) {
          _errorState.value = error.toString();
          _isLoadingState.value = false;
          Log.error('Failed to load rooms: $error');
        },
      );
    } catch (e) {
      _errorState.value = e.toString();
      _isLoadingState.value = false;
      Log.error('Failed to load rooms: $e');
    }
  }

  /// Refresh the rooms list
  void refresh(String userId) {
    Log.info('Refreshing messaging list');
    _loadRooms(userId);
  }

  /// Clear error state
  void clearError() {
    _errorState.value = null;
  }
}
