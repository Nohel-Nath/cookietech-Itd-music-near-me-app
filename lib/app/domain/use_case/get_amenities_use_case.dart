  
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/amenity.dart';
import 'package:music_near_me/app/domain/repository/reference_repository.dart';


/// Use case for fetching the list of available amenities.
class GetAmenitiesUseCase {
  late final ReferenceRepository _referenceRepository = inject<ReferenceRepository>();

  GetAmenitiesUseCase();

  /// Executes the use case and returns a list of [Amenity] objects.
  ///
  /// Throws on failure.
  Future<List<Amenity>> execute() async {
    return await _referenceRepository.getAmenities();
  }
}
