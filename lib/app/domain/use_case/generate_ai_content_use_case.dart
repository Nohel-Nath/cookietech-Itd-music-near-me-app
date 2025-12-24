import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/ai_content_suggestion.dart';
import 'package:music_near_me/app/domain/repository/ai_repository.dart';

class GenerateAiContentParams {
  final String location;
  final String addressLine2;
  final String city;
  final String state;
  final String postalCode;
  final String country;
  final double latitude;
  final double longitude;
  final String neighborhoodType;
  final String spaceType;
  final String parkingType;
  final List<String> amenities;
  final List<String> accessibilityFeatures;
  final List<String> locationTags;
  final int totalSpaces;
  final bool is247;

  const GenerateAiContentParams({
    required this.location,
    required this.addressLine2,
    required this.city,
    required this.state,
    required this.postalCode,
    required this.country,
    required this.latitude,
    required this.longitude,
    required this.neighborhoodType,
    required this.spaceType,
    required this.parkingType,
    required this.amenities,
    required this.accessibilityFeatures,
    required this.locationTags,
    required this.totalSpaces,
    required this.is247,
  });
}

class GenerateAiContentUseCase {
  late final AiRepository _aiRepository = inject<AiRepository>();

  Future<AiContentSuggestion> execute(GenerateAiContentParams params) async {
    return await _aiRepository.generateContentSuggestion(
      location: params.location,
      addressLine2: params.addressLine2,
      city: params.city,
      state: params.state,
      postalCode: params.postalCode,
      country: params.country,
      latitude: params.latitude,
      longitude: params.longitude,
      neighborhoodType: params.neighborhoodType,
      spaceType: params.spaceType,
      parkingType: params.parkingType,
      amenities: params.amenities,
      accessibilityFeatures: params.accessibilityFeatures,
      locationTags: params.locationTags,
      totalSpaces: params.totalSpaces,
      is247: params.is247,
    );
  }
}
