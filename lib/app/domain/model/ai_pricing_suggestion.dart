import 'package:equatable/equatable.dart';

class AiPricingSuggestion extends Equatable {
  final double hourlyRate;
  final double dailyRate;
  final double weeklyRate;
  final double monthlyRate;
  final String reasoning;

  const AiPricingSuggestion({
    required this.hourlyRate,
    required this.dailyRate,
    required this.weeklyRate,
    required this.monthlyRate,
    required this.reasoning,
  });

  @override
  List<Object?> get props => [
        hourlyRate,
        dailyRate,
        weeklyRate,
        monthlyRate,
        reasoning,
      ];

  @override
  String toString() {
    return 'AiPricingSuggestion(hourlyRate: $hourlyRate, dailyRate: $dailyRate, weeklyRate: $weeklyRate, monthlyRate: $monthlyRate, reasoning: $reasoning)';
  }
}
