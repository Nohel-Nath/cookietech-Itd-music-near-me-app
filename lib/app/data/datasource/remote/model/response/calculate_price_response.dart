import 'package:music_near_me/app/data/datasource/remote/model/response/line_items_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/time_breakdown_response.dart';


class CalculatePriceResponse {
  final int totalHours;
  final String bookingType;
  final TimeBreakdownResponse breakdown;
  final LineItemsResponse lineItems;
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
  final String validUntil;

  const CalculatePriceResponse({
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

  factory CalculatePriceResponse.fromJson(dynamic json) {
    return CalculatePriceResponse(
      totalHours: json['total_hours'] as int,
      bookingType: json['booking_type'] as String,
      breakdown: TimeBreakdownResponse.fromJson(json['breakdown'] as Map<String, dynamic>),
      lineItems: LineItemsResponse.fromJson(json['line_items'] as Map<String, dynamic>),
      hourlyRate: (json['hourly_rate'] as num).toDouble(),
      dailyRate: (json['daily_rate'] as num).toDouble(),
      weeklyRate: (json['weekly_rate'] as num).toDouble(),
      monthlyRate: (json['monthly_rate'] as num).toDouble(),
      subtotal: (json['subtotal'] as num).toDouble(),
      driverServiceFee: (json['driver_service_fee'] as num).toDouble(),
      driverServiceFeePercentage: (json['driver_service_fee_percentage'] as num).toDouble(),
      additionalTax: (json['additional_tax'] as num).toDouble(),
      taxPercentage: (json['tax_percentage'] as num).toDouble(),
      totalAmount: (json['total_amount'] as num).toDouble(),
      hostPayableAmount: (json['host_payable_amount'] as num).toDouble(),
      hostServiceFee: (json['host_service_fee'] as num).toDouble(),
      hostServiceFeePercentage: (json['host_service_fee_percentage'] as num).toDouble(),
      pricingToken: json['pricing_token'] as String,
      validUntil: json['valid_until'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['total_hours'] = totalHours;
    data['booking_type'] = bookingType;
    data['breakdown'] = breakdown.toJson();
    data['line_items'] = lineItems.toJson();
    data['hourly_rate'] = hourlyRate;
    data['daily_rate'] = dailyRate;
    data['weekly_rate'] = weeklyRate;
    data['monthly_rate'] = monthlyRate;
    data['subtotal'] = subtotal;
    data['driver_service_fee'] = driverServiceFee;
    data['driver_service_fee_percentage'] = driverServiceFeePercentage;
    data['additional_tax'] = additionalTax;
    data['tax_percentage'] = taxPercentage;
    data['total_amount'] = totalAmount;
    data['host_payable_amount'] = hostPayableAmount;
    data['host_service_fee'] = hostServiceFee;
    data['host_service_fee_percentage'] = hostServiceFeePercentage;
    data['pricing_token'] = pricingToken;
    data['valid_until'] = validUntil;
    return data;
  }

  @override
  String toString() {
    return 'CalculatePriceResponse(totalHours: $totalHours, bookingType: $bookingType, hourlyRate: $hourlyRate, totalAmount: $totalAmount)';
  }
} 