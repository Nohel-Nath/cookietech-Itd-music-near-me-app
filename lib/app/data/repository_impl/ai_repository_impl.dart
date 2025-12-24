import 'package:music_near_me/app/data/datasource/remote/ai_remote_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/ai_generation_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/ai_content_generation_request.dart';
import 'package:music_near_me/app/data/mappers/ai_generation_response_mapper.dart';
import 'package:music_near_me/app/data/mappers/ai_content_generation_response_mapper.dart';
import 'package:music_near_me/app/domain/model/ai_pricing_suggestion.dart';
import 'package:music_near_me/app/domain/model/ai_content_suggestion.dart';
import 'package:music_near_me/app/domain/repository/ai_repository.dart';
import 'package:music_near_me/app/di/service_locator.dart';

class AiRepositoryImpl implements AiRepository {
  late final AiRemoteDatasource _remoteDatasource = inject<AiRemoteDatasource>();

  @override
  Future<AiPricingSuggestion?> generatePricingSuggestion({
    required String location,
    required String spaceType,
    required List<String> amenities,
    required List<String> vehicleTypes,
  }) async {
    // This method signature is simplified for backward compatibility
    // For full context, use generatePricingSuggestionWithContext
    throw UnimplementedError('Use generatePricingSuggestionWithContext for full AI pricing support');
  }

  Future<AiPricingSuggestion> generatePricingSuggestionWithContext({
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
    required List<String> allowedVehicleTypes,
    required int totalSpaces,
    required bool is247,
    required String demandLevel,
  }) async {
    final context = AiPricingContext(
      location: location,
      addressLine2: addressLine2,
      city: city,
      state: state,
      postalCode: postalCode,
      country: country,
      latitude: latitude,
      longitude: longitude,
      neighborhoodType: neighborhoodType,
      spaceType: spaceType,
      parkingType: parkingType,
      amenities: amenities,
      accessibilityFeatures: accessibilityFeatures,
      locationTags: locationTags,
      allowedVehicleTypes: allowedVehicleTypes,
      totalSpaces: totalSpaces,
      is247: is247,
      demandLevel: demandLevel,
    );

    final request = AiGenerationRequest(
      generationType: 'pricing_suggestion',
      context: context,
      options: const {},
    );

    final response = await _remoteDatasource.generateContent(request);
    return response.toPricingSuggestion();
  }

  @override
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
  }) async {
    final context = AiContentContext(
      location: location,
      addressLine2: addressLine2,
      city: city,
      state: state,
      postalCode: postalCode,
      country: country,
      latitude: latitude.toString(),
      longitude: longitude.toString(),
      spaceType: spaceType,
      parkingType: parkingType,
      amenities: amenities,
      nearbyLandmarks: [], // Empty for now
      accessibilityFeatures: accessibilityFeatures,
      totalSpaces: totalSpaces,
      is247: is247,
      locationTags: locationTags,
      allowedVehicleTypes: [], // Empty for now
    );

    final request = AiContentGenerationRequest(
      generationType: 'listing_content',
      context: context,
      options: const {},
    );

    final response = await _remoteDatasource.generateListingContent(request);
    return response.toContentSuggestion();
  }
}
