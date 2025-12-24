import 'package:music_near_me/app/data/datasource/remote/model/response/create_listing_response.dart';

class BookingResponse {
  final String? listingId;
  final String? vehicleId;
  final String? startDatetime;
  final String? endDatetime;
  final String? hostNotes;
  final String? id;
  final String? renterId;
  final double? durationHours;
  final String? bookingType;
  final double? bookingTypeRate;
  final double? hostPayableAmount;
  final double? hostServiceFee;
  final double? driverServiceFee;
  final double? additionalTax;
  final double? totalAmount;
  final String? status;
  final String? vehicleLicensePlate;
  final String? vehicleBrand;
  final String? vehicleModel;
  final String? vehicleColor;
  final String? cancelledAt;
  final String? cancellationType;
  final String? cancellationReason;
  final bool? isExtended;
  final String? createdAt;
  final String? updatedAt;
  final String? confirmedAt;
  final ListingData? listing;

  const BookingResponse({
    required this.listingId,
    required this.vehicleId,
    required this.startDatetime,
    required this.endDatetime,
    this.hostNotes,
    required this.id,
    required this.renterId,
    required this.durationHours,
    required this.bookingType,
    required this.bookingTypeRate,
    required this.hostPayableAmount,
    required this.hostServiceFee,
    required this.driverServiceFee,
    required this.additionalTax,
    required this.totalAmount,
    required this.status,
    required this.vehicleLicensePlate,
    required this.vehicleBrand,
    required this.vehicleModel,
    required this.vehicleColor,
    this.cancelledAt,
    this.cancellationType,
    this.cancellationReason,
    required this.isExtended,
    required this.createdAt,
    required this.updatedAt,
    this.confirmedAt,
    this.listing,
  });

  factory BookingResponse.fromJson(dynamic json) {
    return BookingResponse(
      listingId: json['listing_id'] as String?,
      vehicleId: json['vehicle_id'] as String?,
      startDatetime: json['start_datetime'] as String?,
      endDatetime: json['end_datetime'] as String?,
      hostNotes: json['host_notes'] as String?,
      id: json['id'] as String?,
      renterId: json['renter_id'] as String?,
      durationHours: json['duration_hours'] as double?,
      bookingType: json['booking_type'] as String?,
      bookingTypeRate: json['booking_type_rate'] as double?,
      hostPayableAmount: json['host_payable_amount'] as double?,
      hostServiceFee: json['host_service_fee'] as double?,
      driverServiceFee: json['driver_service_fee'] as double?,
      additionalTax: json['additional_tax'] as double?,
      totalAmount: json['total_amount'] as double?,
      status: json['status'] as String?,
      vehicleLicensePlate: json['vehicle_license_plate'] as String?,
      vehicleBrand: json['vehicle_brand'] as String?,
      vehicleModel: json['vehicle_model'] as String?,
      vehicleColor: json['vehicle_color'] as String?,
      cancelledAt: json['cancelled_at'] as String?,
      cancellationType: json['cancellation_type'] as String?,
      cancellationReason: json['cancellation_reason'] as String?,
      isExtended: json['is_extended'] as bool?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      confirmedAt: json['confirmed_at'] as String?,
      listing: json['listing'] != null ? ListingData.fromJson(json['listing']) : null,
    );
  }

  @override
  String toString() {
    return 'BookingResponse(id: $id, status: $status, bookingType: $bookingType, totalAmount: $totalAmount)';
  }
}