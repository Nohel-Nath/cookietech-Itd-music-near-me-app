import 'package:equatable/equatable.dart';

class LineItems extends Equatable {
  final double monthly;
  final double weekly;
  final double daily;
  final double hourly;

  const LineItems({
    required this.monthly,
    required this.weekly,
    required this.daily,
    required this.hourly,
  });

  factory LineItems.fromJson(Map<String, dynamic> json) {
    return LineItems(
      monthly: (json['monthly'] as num?)?.toDouble() ?? 0.0,
      weekly: (json['weekly'] as num?)?.toDouble() ?? 0.0,
      daily: (json['daily'] as num?)?.toDouble() ?? 0.0,
      hourly: (json['hourly'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'monthly': monthly,
      'weekly': weekly,
      'daily': daily,
      'hourly': hourly,
    };
  }

  @override
  List<Object?> get props => [monthly, weekly, daily, hourly];

  @override
  String toString() {
    return 'LineItems(monthly: $monthly, weekly: $weekly, daily: $daily, hourly: $hourly)';
  }

  /// Check if line items have any non-zero values
  bool get hasLineItems {
    return monthly > 0 || weekly > 0 || daily > 0 || hourly > 0;
  }

  /// Get total amount from all line items
  double get totalAmount {
    return monthly + weekly + daily + hourly;
  }

  /// Get formatted currency string for a specific line item
  String getFormattedAmount(String type) {
    switch (type.toLowerCase()) {
      case 'monthly':
        return '\$${monthly.toStringAsFixed(2)}';
      case 'weekly':
        return '\$${weekly.toStringAsFixed(2)}';
      case 'daily':
        return '\$${daily.toStringAsFixed(2)}';
      case 'hourly':
        return '\$${hourly.toStringAsFixed(2)}';
      default:
        return '\$0.00';
    }
  }

  /// Check if a specific line item is non-zero
  bool hasAmount(String type) {
    switch (type.toLowerCase()) {
      case 'monthly':
        return monthly > 0;
      case 'weekly':
        return weekly > 0;
      case 'daily':
        return daily > 0;
      case 'hourly':
        return hourly > 0;
      default:
        return false;
    }
  }

  /// Get formatted line items as a list for display
  List<Map<String, String>> getFormattedLineItems() {
    final List<Map<String, String>> items = [];
    
    if (monthly > 0) {
      items.add({
        'label': 'Monthly Rate',
        'amount': '\$${monthly.toStringAsFixed(2)}',
      });
    }
    
    if (weekly > 0) {
      items.add({
        'label': 'Weekly Rate',
        'amount': '\$${weekly.toStringAsFixed(2)}',
      });
    }
    
    if (daily > 0) {
      items.add({
        'label': 'Daily Rate',
        'amount': '\$${daily.toStringAsFixed(2)}',
      });
    }
    
    if (hourly > 0) {
      items.add({
        'label': 'Hourly Rate',
        'amount': '\$${hourly.toStringAsFixed(2)}',
      });
    }
    
    return items;
  }

  LineItems copyWith({
    double? monthly,
    double? weekly,
    double? daily,
    double? hourly,
  }) {
    return LineItems(
      monthly: monthly ?? this.monthly,
      weekly: weekly ?? this.weekly,
      daily: daily ?? this.daily,
      hourly: hourly ?? this.hourly,
    );
  }
}