import 'package:equatable/equatable.dart';
  
import 'package:music_near_me/app/domain/model/listing.dart';

  

enum BookingStatus {
  pending,
  confirmed,
  cancelled,
  completed,
  noShow,
}

enum CancellationType {
  renterCancelled,
  hostCancelled,
  systemCancelled,
}

class Booking extends Equatable {
  final String listingId;
  final String vehicleId;
  final DateTime startDateTime;
  final DateTime endDateTime;
  final String? hostNotes;
  final String id;
  final String renterId;
  final double durationHours;
  final String bookingType;
  final double bookingTypeRate;
  final double hostPayableAmount;
  final double hostServiceFee;
  final double driverServiceFee;
  final double additionalTax;
  final double totalAmount;
  final BookingStatus status;
  final String vehicleLicensePlate;
  final String vehicleBrand;
  final String vehicleModel;
  final String vehicleColor;
  final DateTime? cancelledAt;
  final CancellationType? cancellationType;
  final String? cancellationReason;
  final bool isExtended;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? confirmedAt;
  final Listing? listing;

  const Booking({
    required this.listingId,
    required this.vehicleId,
    required this.startDateTime,
    required this.endDateTime,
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

  @override
  List<Object?> get props => [
        listingId,
        vehicleId,
        startDateTime,
        endDateTime,
        hostNotes,
        id,
        renterId,
        durationHours,
        bookingType,
        bookingTypeRate,
        hostPayableAmount,
        hostServiceFee,
        driverServiceFee,
        additionalTax,
        totalAmount,
        status,
        vehicleLicensePlate,
        vehicleBrand,
        vehicleModel,
        vehicleColor,
        cancelledAt,
        cancellationType,
        cancellationReason,
        isExtended,
        createdAt,
        updatedAt,
        confirmedAt,
    listing,
      ];

  @override
  String toString() {
    return 'Booking(id: $id, status: $status, bookingType: $bookingType, totalAmount: $totalAmount, listing: $listing)';
  }

  /// Get formatted vehicle information
  String get formattedVehicle {
    return '$vehicleBrand | $vehicleModel';
  }

  /// Get formatted duration
  String get formattedDuration {
    if (durationHours < 1) {
      final minutes = (durationHours * 60).round();
      return '$minutes minute${minutes == 1 ? '' : 's'}';
    } else if (durationHours == durationHours.toInt()) {
      final hours = durationHours.toInt();
      return '$hours hour${hours == 1 ? '' : 's'}';
    } else {
      final wholeHours = durationHours.toInt();
      final remainingMinutes = ((durationHours - wholeHours) * 60).round();
      if (remainingMinutes == 0) {
        return '$wholeHours hour${wholeHours == 1 ? '' : 's'}';
      } else {
        return '${wholeHours}h ${remainingMinutes}m';
      }
    }
  }

  /// Check if booking is active (not cancelled or completed)
  bool get isActive {
    return status != BookingStatus.cancelled && status != BookingStatus.completed;
  }


  /// Get total cost including all fees
  double get totalCost {
    return totalAmount;
  }

  /// Get net amount (total - fees - tax)
  double get netAmount {
    return totalAmount - driverServiceFee - additionalTax;
  }

  Booking copyWith({
    String? listingId,
    String? vehicleId,
    DateTime? startDateTime,
    DateTime? endDateTime,
    String? hostNotes,
    String? id,
    String? renterId,
    double? durationHours,
    String? bookingType,
    double? bookingTypeRate,
    double? hostPayableAmount,
    double? hostServiceFee,
    double? driverServiceFee,
    double? additionalTax,
    double? totalAmount,
    BookingStatus? status,
    String? vehicleLicensePlate,
    String? vehicleBrand,
    String? vehicleModel,
    String? vehicleColor,
    DateTime? cancelledAt,
    CancellationType? cancellationType,
    String? cancellationReason,
    bool? isExtended,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? confirmedAt,
    Listing? listing,
  }) {
    return Booking(
      listingId: listingId ?? this.listingId,
      vehicleId: vehicleId ?? this.vehicleId,
      startDateTime: startDateTime ?? this.startDateTime,
      endDateTime: endDateTime ?? this.endDateTime,
      hostNotes: hostNotes ?? this.hostNotes,
      id: id ?? this.id,
      renterId: renterId ?? this.renterId,
      durationHours: durationHours ?? this.durationHours,
      bookingType: bookingType ?? this.bookingType,
      bookingTypeRate: bookingTypeRate ?? this.bookingTypeRate,
      hostPayableAmount: hostPayableAmount ?? this.hostPayableAmount,
      hostServiceFee: hostServiceFee ?? this.hostServiceFee,
      driverServiceFee: driverServiceFee ?? this.driverServiceFee,
      additionalTax: additionalTax ?? this.additionalTax,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
      vehicleLicensePlate: vehicleLicensePlate ?? this.vehicleLicensePlate,
      vehicleBrand: vehicleBrand ?? this.vehicleBrand,
      vehicleModel: vehicleModel ?? this.vehicleModel,
      vehicleColor: vehicleColor ?? this.vehicleColor,
      cancelledAt: cancelledAt ?? this.cancelledAt,
      cancellationType: cancellationType ?? this.cancellationType,
      cancellationReason: cancellationReason ?? this.cancellationReason,
      isExtended: isExtended ?? this.isExtended,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      confirmedAt: confirmedAt ?? this.confirmedAt,
      listing:  listing ?? this.listing
    );
  }
}