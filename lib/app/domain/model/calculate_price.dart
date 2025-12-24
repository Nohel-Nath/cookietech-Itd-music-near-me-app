import 'package:equatable/equatable.dart';

import 'package:music_near_me/app/domain/model/time_breakdown.dart';
import 'package:music_near_me/app/domain/model/line_items.dart';

class CalculatePrice extends Equatable {
  final int totalHours;
  final String bookingType;
  final TimeBreakdown breakdown;
  final LineItems lineItems;
  final double hourlyRate;
  final double dailyRate;
  final double weeklyRate;
  final double monthlyRate;
  final double subtotal;
  final double driverServiceFee;
  final double driverServiceFeePercentage;
  final double additionalTax;
  final double taxPercentage;
  final double totalAmount;
  final double hostPayableAmount;
  final double hostServiceFee;
  final double hostServiceFeePercentage;
  final String pricingToken;
  final DateTime validUntil;

  const CalculatePrice({
    required this.totalHours,
    required this.bookingType,
    required this.breakdown,
    required this.lineItems,
    required this.hourlyRate,
    required this.dailyRate,
    required this.weeklyRate,
    required this.monthlyRate,
    required this.subtotal,
    required this.driverServiceFee,
    required this.driverServiceFeePercentage,
    required this.additionalTax,
    required this.taxPercentage,
    required this.totalAmount,
    required this.hostPayableAmount,
    required this.hostServiceFee,
    required this.hostServiceFeePercentage,
    required this.pricingToken,
    required this.validUntil,
  });

  @override
  List<Object?> get props => [
        totalHours,
        bookingType,
        breakdown,
        lineItems,
        hourlyRate,
        dailyRate,
        weeklyRate,
        monthlyRate,
        subtotal,
        driverServiceFee,
        driverServiceFeePercentage,
        additionalTax,
        taxPercentage,
        totalAmount,
        hostPayableAmount,
        hostServiceFee,
        hostServiceFeePercentage,
        pricingToken,
        validUntil,
      ];

  @override
  String toString() {
    return 'CalculatePrice(totalHours: $totalHours, bookingType: $bookingType, hourlyRate: $hourlyRate, totalAmount: $totalAmount, validUntil: $validUntil)';
  }

  CalculatePrice copyWith({
    int? totalHours,
    String? bookingType,
    TimeBreakdown? breakdown,
    LineItems? lineItems,
    double? hourlyRate,
    double? dailyRate,
    double? weeklyRate,
    double? monthlyRate,
    double? subtotal,
    double? driverServiceFee,
    double? driverServiceFeePercentage,
    double? additionalTax,
    double? taxPercentage,
    double? totalAmount,
    double? hostPayableAmount,
    double? hostServiceFee,
    double? hostServiceFeePercentage,
    String? pricingToken,
    DateTime? validUntil,
  }) {
    return CalculatePrice(
      totalHours: totalHours ?? this.totalHours,
      bookingType: bookingType ?? this.bookingType,
      breakdown: breakdown ?? this.breakdown,
      lineItems: lineItems ?? this.lineItems,
      hourlyRate: hourlyRate ?? this.hourlyRate,
      dailyRate: dailyRate ?? this.dailyRate,
      weeklyRate: weeklyRate ?? this.weeklyRate,
      monthlyRate: monthlyRate ?? this.monthlyRate,
      subtotal: subtotal ?? this.subtotal,
      driverServiceFee: driverServiceFee ?? this.driverServiceFee,
      driverServiceFeePercentage: driverServiceFeePercentage ?? this.driverServiceFeePercentage,
      additionalTax: additionalTax ?? this.additionalTax,
      taxPercentage: taxPercentage ?? this.taxPercentage,
      totalAmount: totalAmount ?? this.totalAmount,
      hostPayableAmount: hostPayableAmount ?? this.hostPayableAmount,
      hostServiceFee: hostServiceFee ?? this.hostServiceFee,
      hostServiceFeePercentage: hostServiceFeePercentage ?? this.hostServiceFeePercentage,
      pricingToken: pricingToken ?? this.pricingToken,
      validUntil: validUntil ?? this.validUntil,
    );
  }
}