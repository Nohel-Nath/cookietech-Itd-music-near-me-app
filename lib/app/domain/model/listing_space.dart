import 'package:music_near_me/app/domain/model/space_type.dart';
import 'package:equatable/equatable.dart';

class ListingSpace extends Equatable {
  final SpaceType spaceType;
  final List<String> vehicleTypes;
  final int capacity;
  final double hourlyPrice;
  final double dailyPrice;
  final double weeklyPrice;
  final double monthlyPrice;

  const ListingSpace({
    required this.spaceType,
    required this.vehicleTypes,
    required this.capacity,
    required this.hourlyPrice,
    required this.dailyPrice,
    required this.weeklyPrice,
    required this.monthlyPrice,
  });

  @override
  List<Object?> get props => [
    spaceType,
    vehicleTypes,
    capacity,
    hourlyPrice,
    dailyPrice,
    weeklyPrice,
    monthlyPrice,
  ];

  ListingSpace copyWith({
    SpaceType? spaceType,
    List<String>? vehicleTypes,
    int? capacity,
    double? hourlyPrice,
    double? dailyPrice,
    double? weeklyPrice,
    double? monthlyPrice,
  }) {
    return ListingSpace(
      spaceType: spaceType ?? this.spaceType,
      vehicleTypes: vehicleTypes ?? this.vehicleTypes,
      capacity: capacity ?? this.capacity,
      hourlyPrice: hourlyPrice ?? this.hourlyPrice,
      dailyPrice: dailyPrice ?? this.dailyPrice,
      weeklyPrice: weeklyPrice ?? this.weeklyPrice,
      monthlyPrice: monthlyPrice ?? this.monthlyPrice,
    );
  }

  ListingSpace.empty()
    : spaceType = SpaceType.none,
      vehicleTypes = [],
      capacity = 1,
      hourlyPrice = 0.0,
      dailyPrice = 0.0,
      weeklyPrice = 0.0,
      monthlyPrice = 0.0;

  // Validation getters
  bool get hasSelectedSpaceType => spaceType != SpaceType.none;
  bool get hasSelectedVehicleTypes => vehicleTypes.isNotEmpty;
  bool get hasValidCapacity => capacity > 0;
  bool get hasValidPricing => hourlyPrice > 0 && dailyPrice > 0 && weeklyPrice > 0 && monthlyPrice > 0;
  bool get isValid => hasSelectedSpaceType && hasSelectedVehicleTypes && hasValidCapacity && hasValidPricing;
}
