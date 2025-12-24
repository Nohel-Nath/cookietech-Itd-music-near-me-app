import 'package:music_near_me/app/data/datasource/remote/model/response/calculate_price_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/time_breakdown_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/line_items_response.dart';
import 'package:music_near_me/app/domain/model/calculate_price.dart';
import 'package:music_near_me/app/domain/model/time_breakdown.dart';
import 'package:music_near_me/app/domain/model/line_items.dart';
import 'package:music_near_me/app/utlis/date_time_utils.dart';


extension CalculatePriceResponseMapper on CalculatePriceResponse {
  /// Maps a [CalculatePriceResponse] (DTO) to the Domain [CalculatePrice] entity.
  CalculatePrice toCalculatePrice() {
    return CalculatePrice(
      totalHours: totalHours,
      bookingType: bookingType,
      breakdown: breakdown.toTimeBreakdown(),
      lineItems: lineItems.toLineItems(),
      hourlyRate: hourlyRate,
      dailyRate: dailyRate,
      weeklyRate: weeklyRate,
      monthlyRate: monthlyRate,
      subtotal: subtotal,
      driverServiceFee: driverServiceFee,
      driverServiceFeePercentage: driverServiceFeePercentage,
      additionalTax: additionalTax,
      taxPercentage: taxPercentage,
      totalAmount: totalAmount,
      hostPayableAmount: hostPayableAmount,
      hostServiceFee: hostServiceFee,
      hostServiceFeePercentage: hostServiceFeePercentage,
      pricingToken: pricingToken,
  
      validUntil: DateTimeutlis.utcStringToLocal(validUntil),
    );
  }

}

extension TimeBreakdownResponseMapper on TimeBreakdownResponse {
  /// Maps a [TimeBreakdownResponse] (DTO) to the Domain [TimeBreakdown] entity.
  TimeBreakdown toTimeBreakdown() {
    return TimeBreakdown(
      months: months,
      weeks: weeks,
      days: days,
      hours: hours,
    );
  }
}

extension LineItemsResponseMapper on LineItemsResponse {
  /// Maps a [LineItemsResponse] (DTO) to the Domain [LineItems] entity.
  LineItems toLineItems() {
    return LineItems(
      monthly: monthly,
      weekly: weekly,
      daily: daily,
      hourly: hourly,
    );
  }

}