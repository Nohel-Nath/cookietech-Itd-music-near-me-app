
import 'package:music_near_me/app/data/datasource/remote/model/response/ai_generation_response.dart';
import 'package:music_near_me/app/domain/model/ai_pricing_suggestion.dart';
import 'package:music_near_me/app/domain/model/ai_content_suggestion.dart';

  

extension AiGenerationResponseMapper on AiGenerationResponse {
  /// Maps [AiGenerationResponse] to [AiPricingSuggestion] domain model
  AiPricingSuggestion toPricingSuggestion() {
    if (!success) {
      throw Exception('Something is wrong');
    }

    // Convert the content directly to pricing suggestions
    final pricingSuggestions = content.toPricingSuggestions();
    if (pricingSuggestions == null) {
      throw Exception('Pricing is not there');
    }
    
    return AiPricingSuggestion(
      hourlyRate: pricingSuggestions.hourlyRate ?? 0.0,
      dailyRate: pricingSuggestions.dailyRate ?? 0,
      weeklyRate: pricingSuggestions.weeklyRate ?? 0,
      monthlyRate: pricingSuggestions.monthlyRate ?? 0,
      reasoning: pricingSuggestions.reasoning ?? '',
    );
  }

  /// Maps [AiGenerationResponse] to [AiContentSuggestion] domain model
  AiContentSuggestion toContentSuggestion() {
    if (!success) {
      throw Exception('AI content generation failed');
    }

    // // Extract title and description from the content
    // final contentData = content.data;
    // if (contentData == null) {
    //   throw Exception('No content data available');
    // }

    // final title = contentData['title'] as String? ?? 'Parking Space Available';
    // final description = contentData['description'] as String? ?? 'Convenient parking space available for rent.';
    
    return AiContentSuggestion(
      title: "Some title",
      description: "Description",
    );
  }
}
