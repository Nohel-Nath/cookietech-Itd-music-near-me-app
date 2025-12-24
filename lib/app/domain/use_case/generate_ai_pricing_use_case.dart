
import 'package:music_near_me/app/domain/model/ai_pricing_suggestion.dart';
import 'package:music_near_me/app/domain/repository/ai_repository.dart';
import 'package:music_near_me/app/data/repository_impl/ai_repository_impl.dart';


class GenerateAiPricingParams {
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
  final List<String> allowedVehicleTypes;
  final int totalSpaces;
  final bool is247;
  final String demandLevel;

  const GenerateAiPricingParams({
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
    required this.allowedVehicleTypes,
    required this.totalSpaces,
    required this.is247,
    required this.demandLevel,
  });
}

class GenerateAiPricingUseCase {
  late final AiRepository _aiRepository;

  GenerateAiPricingUseCase(this._aiRepository);

  Future<AiPricingSuggestion> execute(GenerateAiPricingParams params) async {
    // Cast to the implementation to access the new method
    final aiRepoImpl = _aiRepository as AiRepositoryImpl;
    
    return await aiRepoImpl.generatePricingSuggestionWithContext(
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
      allowedVehicleTypes: params.allowedVehicleTypes,
      totalSpaces: params.totalSpaces,
      is247: params.is247,
      demandLevel: params.demandLevel,
    );
  }
}
