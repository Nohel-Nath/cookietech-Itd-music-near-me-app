
import 'package:music_near_me/app/data/datasource/remote/model/response/earnings_response.dart';
import 'package:music_near_me/app/domain/model/earnings.dart' as domain;
import 'package:music_near_me/app/utlis/date_time_utils.dart';



extension EarningsResponseMapper on EarningsResponse {
  domain.Earnings toEarnings() {
    return domain.Earnings(
      totalBookings: earnings.totalBookings,
      totalEarnings: earnings.totalEarnings,
      sevenDaysEarnings: earnings.sevenDaysEarnings,
      dailyBreakdown: earnings.dailyBreakdown.map((e) => e.toDailyEarning()).toList(),
      totalFees: earnings.totalFees,
    );
  }
}

extension DailyEarningResponseMapper on DailyEarning {
  domain.DailyEarning toDailyEarning() {
    return domain.DailyEarning(

      localDate: DateTimeutlis.utcStringToLocal(date), // Convert UTC string to local DateTime
      earnings: earnings,
    );
  }
}
