class AiGenerationResponse {
  final AiGeneratedContent content;
  final double costEstimate;
  final String generationType;
  final String modelUsed;
  final String providerUsed;
  final bool success;
  final int tokensUsed;

  const AiGenerationResponse({
    required this.content,
    required this.costEstimate,
    required this.generationType,
    required this.modelUsed,
    required this.providerUsed,
    required this.success,
    required this.tokensUsed,
  });

  factory AiGenerationResponse.fromJson(Map<String, dynamic> json) {
    return AiGenerationResponse(
      content: AiGeneratedContent.fromJson(json['content'] as Map<String, dynamic>? ?? {}),
      costEstimate: (json['cost_estimate'] as num?)?.toDouble() ?? 0.0,
      generationType: json['generation_type'] as String? ?? '',
      modelUsed: json['model_used'] as String? ?? '',
      providerUsed: json['provider_used'] as String? ?? '',
      success: json['success'] as bool? ?? false,
      tokensUsed: json['tokens_used'] as int? ?? 0,
    );
  }
}

class AiGeneratedContent {
  final String? hourlyRate;
  final String? dailyRate;
  final String? weeklyRate;
  final String? monthlyRate;
  final String? reasoning;
  final String? marketComparison;
  final String? confidence;

  const AiGeneratedContent({
    this.hourlyRate,
    this.dailyRate,
    this.weeklyRate,
    this.monthlyRate,
    this.reasoning,
    this.marketComparison,
    this.confidence,
  });

  factory AiGeneratedContent.fromJson(Map<String, dynamic> json) {
    // Check if there's a raw_response field in the content
    final rawResponse = json['raw_response'] as String?;
    
    if (rawResponse != null) {
      // Parse from raw_response string
      return _fromRawResponse(rawResponse, json);
    } else {
      // Parse directly from content fields
      return AiGeneratedContent(
        hourlyRate: json['hourly_rate'] as String?,
        dailyRate: json['daily_rate'] as String?,
        weeklyRate: json['weekly_rate'] as String?,
        monthlyRate: json['monthly_rate'] as String?,
        reasoning: json['reasoning'] as String?,
        marketComparison: json['market_comparison'] as String?,
        confidence: json['confidence'] as String?,
      );
    }
  }

  static AiGeneratedContent _fromRawResponse(String rawResponse, Map<String, dynamic> originalJson) {
    try {
      // Extract pricing and other data using regex patterns since raw_response 
      // contains JSON-like data mixed with explanatory text
      final extractedData = _extractDataWithRegex(rawResponse);
      
      return AiGeneratedContent(
        hourlyRate: extractedData['hourly_rate'],
        dailyRate: extractedData['daily_rate'],
        weeklyRate: extractedData['weekly_rate'],
        monthlyRate: extractedData['monthly_rate'],
        reasoning: extractedData['reasoning'],
        marketComparison: extractedData['market_comparison'],
        confidence: extractedData['confidence'],
      );
    } catch (e) {
      // If regex parsing fails, try to use any direct fields from originalJson as fallback
      return AiGeneratedContent(
        hourlyRate: originalJson['hourly_rate'] as String?,
        dailyRate: originalJson['daily_rate'] as String?,
        weeklyRate: originalJson['weekly_rate'] as String?,
        monthlyRate: originalJson['monthly_rate'] as String?,
        reasoning: originalJson['reasoning'] as String?,
        marketComparison: originalJson['market_comparison'] as String?,
        confidence: originalJson['confidence'] as String?,
      );
    }
  }

  static Map<String, String?> _extractDataWithRegex(String rawResponse) {
    final result = <String, String?>{};
    
    // Extract pricing rates using regex patterns
    final pricingPatterns = {
      'hourly_rate': RegExp(r'"hourly_rate":\s*([0-9]+(?:\.[0-9]+)?)', multiLine: true),
      'daily_rate': RegExp(r'"daily_rate":\s*([0-9]+(?:\.[0-9]+)?)', multiLine: true),
      'weekly_rate': RegExp(r'"weekly_rate":\s*([0-9]+(?:\.[0-9]+)?)', multiLine: true),
      'monthly_rate': RegExp(r'"monthly_rate":\s*([0-9]+(?:\.[0-9]+)?)', multiLine: true),
    };
    
    // Extract pricing values
    for (final entry in pricingPatterns.entries) {
      final match = entry.value.firstMatch(rawResponse);
      if (match != null && match.group(1) != null) {
        result[entry.key] = match.group(1)!;
      }
    }
    
    // Extract reasoning - look for text between "reasoning": and the next field or closing brace
    final reasoningMatch = RegExp(
      r'"reasoning":\s*"([^"]*(?:\\.[^"]*)*)"',
      multiLine: true,
      dotAll: true,
    ).firstMatch(rawResponse);
    
    if (reasoningMatch != null && reasoningMatch.group(1) != null) {
      result['reasoning'] = reasoningMatch.group(1)!
          .replaceAll(r'\"', '"')  // Unescape quotes
          .replaceAll(r'\\', '\\'); // Handle escaped backslashes
    }
    
    // Extract market_comparison - similar pattern to reasoning
    final marketComparisonMatch = RegExp(
      r'"market_comparison":\s*"([^"]*(?:\\.[^"]*)*)"',
      multiLine: true,
      dotAll: true,
    ).firstMatch(rawResponse);
    
    if (marketComparisonMatch != null && marketComparisonMatch.group(1) != null) {
      result['market_comparison'] = marketComparisonMatch.group(1)!
          .replaceAll(r'\"', '"')  // Unescape quotes
          .replaceAll(r'\\', '\\'); // Handle escaped backslashes
    }
    
    // Extract confidence - simpler pattern as it's usually a single word
    final confidenceMatch = RegExp(
      r'"confidence":\s*"([^"]+)"',
      multiLine: true,
    ).firstMatch(rawResponse);
    
    if (confidenceMatch != null && confidenceMatch.group(1) != null) {
      result['confidence'] = confidenceMatch.group(1)!;
    }
    
    return result;
  }

  // Helper method to convert to PricingSuggestions for backward compatibility
  PricingSuggestions? toPricingSuggestions() {
    try {
      return PricingSuggestions(
        hourlyRate: hourlyRate != null ? double.tryParse(hourlyRate!) : null,
        dailyRate: dailyRate != null ? double.tryParse(dailyRate!) : null,
        weeklyRate: weeklyRate != null ? double.tryParse(weeklyRate!) : null,
        monthlyRate: monthlyRate != null ? double.tryParse(monthlyRate!) : null,
        reasoning: reasoning,
      );
    } catch (e) {
      return null;
    }
  }
}

class PricingSuggestions {
  final double? dailyRate;
  final double? hourlyRate;
  final double? monthlyRate;
  final String? reasoning;
  final double? weeklyRate;

  const PricingSuggestions({
    this.dailyRate,
    this.hourlyRate,
    this.monthlyRate,
    this.reasoning,
    this.weeklyRate,
  });

  factory PricingSuggestions.fromJson(Map<String, dynamic> json) {
    return PricingSuggestions(
      dailyRate: (json['daily_rate'] as num?)?.toDouble(),
      hourlyRate: (json['hourly_rate'] as num?)?.toDouble(),
      monthlyRate: (json['monthly_rate'] as num?)?.toDouble(),
      reasoning: json['reasoning'] as String?,
      weeklyRate: (json['weekly_rate'] as num?)?.toDouble(),
    );
  }
}
