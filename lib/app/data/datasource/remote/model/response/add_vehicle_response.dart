import 'package:music_near_me/app/data/datasource/remote/model/response/vehicle_response.dart';


class AddVehicleResponse {
  final bool success;
  final String message;
  final VehicleResponse vehicle;

  const AddVehicleResponse({
    required this.success,
    required this.message,
    required this.vehicle,
  });

  factory AddVehicleResponse.fromJson(dynamic json) {
    return AddVehicleResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      vehicle: VehicleResponse.fromJson(json['vehicle'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'vehicle': vehicle.toJson(),
    };
  }
}
