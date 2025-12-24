import 'package:equatable/equatable.dart';

class CalculatePriceRequest extends Equatable {
  final String listingId;
  final String startDatetime;
  final String endDatetime;
  final String? vehicleId;

  const CalculatePriceRequest({
    required this.listingId,
    required this.startDatetime,
    required this.endDatetime,
    this.vehicleId = '3fa85f64-5717-4562-b3fc-2c963f66afa6',
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['listing_id'] = listingId;
    data['start_datetime'] = startDatetime;
    data['end_datetime'] = endDatetime;
    
    if (vehicleId != null) {
      data['vehicle_id'] = vehicleId;
    }
    
    return data;
  }

  factory CalculatePriceRequest.fromJson(Map<String, dynamic> json) {
    return CalculatePriceRequest(
      listingId: json['listing_id'] as String,
      startDatetime: json['start_datetime'] as String,
      endDatetime: json['end_datetime'] as String,
      vehicleId: json['vehicle_id'] as String?,
    );
  }

  @override
  List<Object?> get props => [listingId, startDatetime, endDatetime, vehicleId];

  @override
  String toString() {
    return 'CalculatePriceRequest(listingId: $listingId, startDatetime: $startDatetime, endDatetime: $endDatetime, vehicleId: $vehicleId)';
  }

  /// Create a request from DateTime objects
  factory CalculatePriceRequest.fromDateTime({
    required String listingId,
    required DateTime startDateTime,
    required DateTime endDateTime,
  }) {
    return CalculatePriceRequest(
      listingId: listingId,
      startDatetime: startDateTime.toUtc().toIso8601String(),
      endDatetime: endDateTime.toUtc().toIso8601String(),
    );
  }

  /// Create a copy with updated values
  CalculatePriceRequest copyWith({
    String? listingId,
    String? startDatetime,
    String? endDatetime,
    String? vehicleId,
  }) {
    return CalculatePriceRequest(
      listingId: listingId ?? this.listingId,
      startDatetime: startDatetime ?? this.startDatetime,
      endDatetime: endDatetime ?? this.endDatetime,
      vehicleId: vehicleId ?? this.vehicleId,
    );
  }
}