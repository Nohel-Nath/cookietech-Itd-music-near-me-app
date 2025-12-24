  
import 'package:music_near_me/app/data/datasource/remote/model/response/ai_content_generation_response.dart';
import 'package:music_near_me/app/domain/model/ai_content_suggestion.dart';



extension AiContentGenerationResponseMapper on AiContentGenerationResponse {
  /// Maps [AiContentGenerationResponse] to [AiContentSuggestion] domain model
  AiContentSuggestion toContentSuggestion() {
    if (!success) {
      throw Exception('AI content generation failed: ${error ?? 'Unknown error'}');
    }

    return AiContentSuggestion(
      title: content.title,
      description: content.description,
    );
  }
}
