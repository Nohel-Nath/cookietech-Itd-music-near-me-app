import 'package:equatable/equatable.dart';

class BookingRequest extends Equatable {
  final String listingId;
  final String vehicleId;
  final String startDatetime;
  final String endDatetime;
  final String? hostNotes;
  final String pricingToken;
  final double expectedTotal;
  final String? specialInstructions;
  final String paymentMethodId;

  const BookingRequest({
    required this.listingId,
    required this.vehicleId,
    required this.startDatetime,
    required this.endDatetime,
    this.hostNotes,
    required this.pricingToken,
    required this.expectedTotal,
    this.specialInstructions,
    required this.paymentMethodId
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['listing_id'] = listingId;
    data['vehicle_id'] = vehicleId;
    data['start_datetime'] = startDatetime;
    data['end_datetime'] = endDatetime;
    data['pricing_token'] = pricingToken;
    data['expected_total'] = expectedTotal;
    
    if (hostNotes != null) {
      data['host_notes'] = hostNotes;
    }
    
    if (specialInstructions != null) {
      data['special_instructions'] = specialInstructions;
    }

    data['payment_method_id'] = paymentMethodId;
    
    return data;
  }


  @override
  List<Object?> get props => [
        listingId,
        vehicleId,
        startDatetime,
        endDatetime,
        hostNotes,
        pricingToken,
        expectedTotal,
        specialInstructions,
      ];

  @override
  String toString() {
    return 'BookingRequest(listingId: $listingId, vehicleId: $vehicleId, startDatetime: $startDatetime, endDatetime: $endDatetime, expectedTotal: $expectedTotal)';
  }


  /// Create a copy with updated values
  BookingRequest copyWith({
    String? listingId,
    String? vehicleId,
    String? startDatetime,
    String? endDatetime,
    String? hostNotes,
    String? pricingToken,
    double? expectedTotal,
    String? specialInstructions,
    String? paymentMethodId
  }) {
    return BookingRequest(
      listingId: listingId ?? this.listingId,
      vehicleId: vehicleId ?? this.vehicleId,
      startDatetime: startDatetime ?? this.startDatetime,
      endDatetime: endDatetime ?? this.endDatetime,
      hostNotes: hostNotes ?? this.hostNotes,
      pricingToken: pricingToken ?? this.pricingToken,
      expectedTotal: expectedTotal ?? this.expectedTotal,
      specialInstructions: specialInstructions ?? this.specialInstructions,
      paymentMethodId: paymentMethodId ?? this.paymentMethodId
    );
  }
}