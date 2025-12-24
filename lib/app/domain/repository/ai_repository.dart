
import 'package:music_near_me/app/domain/model/ai_pricing_suggestion.dart';
import 'package:music_near_me/app/domain/model/ai_content_suggestion.dart';



abstract class AiRepository {
  Future<AiPricingSuggestion?> generatePricingSuggestion({
    required String location,
    required String spaceType,
    required List<String> amenities,
    required List<String> vehicleTypes,
  });

  Future<AiContentSuggestion> generateContentSuggestion({
    required String location,
    required String addressLine2,
    required String city,
    required String state,
    required String postalCode,
    required String country,
    required double latitude,
    required double longitude,
    required String neighborhoodType,
    required String spaceType,
    required String parkingType,
    required List<String> amenities,
    required List<String> accessibilityFeatures,
    required List<String> locationTags,
    required int totalSpaces,
    required bool is247,
  });
}
