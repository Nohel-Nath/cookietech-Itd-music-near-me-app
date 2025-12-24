import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/vehicle.dart';
import 'package:music_near_me/app/domain/use_case/get_vehicles_use_case.dart';

class SelectVehicleViewModel extends ViewModel {
  late final GetVehiclesUseCase _getVehiclesUseCase =
      inject<GetVehiclesUseCase>();

  // Pagination state for vehicles
  late final PagingCommandState<Vehicle> vehiclesPagingState =
      createPagingCommandState<Vehicle>(
        pageLoader: _loadVehiclesPage,
        config: const PagingConfig(
          pageSize: 10,
          initialPage: 1,
          loadMoreThreshold: 0.85,
          debounceMilliseconds: 800,
        ),
      );

  late final MutableState<Vehicle?> _selectedVehicleState =
      createMutableState<Vehicle?>(initialValue: null);

  DataState<Vehicle?> get selectedVehicleState => _selectedVehicleState;

  void selectVehicle(Vehicle? vehicle) {
    _selectedVehicleState.value = vehicle;
  }

  // Search functionality
  String _searchQuery = '';
  late final MutableState<List<Vehicle>> _filteredVehiclesState =
      createMutableState<List<Vehicle>>(initialValue: <Vehicle>[]);

  String get searchQuery => _searchQuery;

  // Reactive filtered vehicles state
  MutableState<List<Vehicle>> get filteredVehiclesState =>
      _filteredVehiclesState;

  List<Vehicle> get filteredVehicles => _searchQuery.isEmpty
      ? vehiclesPagingState.value
      : _filteredVehiclesState.value;

  /// Load a page of vehicles
  Future<List<Vehicle>> _loadVehiclesPage(PagingParams params) async {
    final getVehiclesParams = GetVehiclesParams(
      page: params.page,
      size: params.size,
    );
    return await _getVehiclesUseCase.execute(getVehiclesParams);
  }

  /// Search through vehicles
  void searchVehicles(String query) {
    _searchQuery = query.toLowerCase().trim();

    if (_searchQuery.isEmpty) {
      _filteredVehiclesState.value = <Vehicle>[];
    } else {
      _filteredVehiclesState.value = vehiclesPagingState.value.where((vehicle) {
        return vehicle.model.toLowerCase().contains(_searchQuery) ||
            vehicle.brand.toLowerCase().contains(_searchQuery) ||
            vehicle.licensePlate.toLowerCase().contains(_searchQuery) ||
            vehicle.vehicleType.name.toLowerCase().contains(_searchQuery);
      }).toList();
    }
  }

  /// Clear search and show all vehicles
  void clearSearch() {
    _searchQuery = '';
    _filteredVehiclesState.value = <Vehicle>[];
  }

  /// Get all vehicles (for backward compatibility)
  List<Vehicle> get allVehicles => filteredVehicles;
}
