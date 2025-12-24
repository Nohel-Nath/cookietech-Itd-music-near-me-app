import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/vehicle.dart';
import 'package:music_near_me/app/domain/model/vehicle_type.dart';
import 'package:music_near_me/app/domain/use_case/add_vehicle_use_case.dart';
import 'package:music_near_me/app/domain/use_case/update_vehicle_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_vehicle_types_use_case.dart';

class AddVehicleViewModel extends ViewModel {
  final Vehicle? _editingVehicle;

  late final GetVehicleTypesUseCase _getVehicleTypesUseCase =
      inject<GetVehicleTypesUseCase>();
  late final AddVehicleUseCase _addVehicleUseCase = inject<AddVehicleUseCase>();
  late final UpdateVehicleUseCase _updateVehicleUseCase = inject<UpdateVehicleUseCase>();

  // Vehicle types list
  late final CommandState<List<VehicleType>> vehicleTypesCommand =
      createCommandState<List<VehicleType>>();

  late final CommandState<Vehicle> addVehicleCommand =
      createCommandState<Vehicle>(action: _submitVehicle);

  AddVehicleViewModel({Vehicle? editingVehicle}) : _editingVehicle = editingVehicle {
    _initializeFromVehicle();
  }

  String _brand = '';

  String get brand => _brand;
  String _model = '';

  String get model => _model;

  late final MutableState<String> _colorState = createMutableState<String>(
    initialValue: '',
  );

  DataState<String> get colorState => _colorState;
  String _licensePlate = '';

  String get licensePlate => _licensePlate;
  String _year = '';

  String get year => _year;
  VehicleType? _selectedVehicleType;

  VehicleType? get selectedVehicleType => _selectedVehicleType;

  void selectVehicleType(VehicleType? type) {
    _selectedVehicleType = type;
  }

  void setBrand(String value) {
    _brand = value;
  }

  void setModel(String value) {
    _model = value;
  }

  void setColor(String value) {
    _colorState.value = value;
  }

  void setLicensePlate(String value) {
    _licensePlate = value;
  }

  void setYear(String value) {
    _year = value;
  }

  bool get isEditing => _editingVehicle != null;

  void _initializeFromVehicle() {
    if (_editingVehicle != null) {
      _brand = _editingVehicle.brand;
      _model = _editingVehicle.model;
      _colorState.value = _editingVehicle.color;
      _licensePlate = _editingVehicle.licensePlate;
      _year = _editingVehicle.year;
      _selectedVehicleType = _editingVehicle.vehicleType;
    }
  }

  Future<Vehicle> _submitVehicle() async {
    if (isEditing && _editingVehicle != null) {
      final params = UpdateVehicleParams(
        vehicleId: _editingVehicle.id,
        model: _model,
        color: _colorState.value,
        licensePlate: _licensePlate,
        brand: _brand,
        year: _year,
        vehicleTypeId: _selectedVehicleType?.id ?? '',
      );
      return await _updateVehicleUseCase.execute(params);
    } else {
      final params = AddVehicleParams(
        model: '',
        color: '',
        licensePlate: '',
        brand: '',
        year: '',
        vehicleTypeId: '',
      );
      return await _addVehicleUseCase.execute(params);
    }
  }

  // Selected vehicle type

  /// Load vehicle types from the API
  Future<void> loadVehicleTypes() async {
    vehicleTypesCommand.executeExact(
      action: () async {
        return await _getVehicleTypesUseCase.execute();
      },
    );
  }
}
