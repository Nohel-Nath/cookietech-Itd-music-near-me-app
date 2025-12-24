
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/listing_tag.dart';
import 'package:music_near_me/app/domain/repository/reference_repository.dart';

/// Use case for fetching the list of available tags.
class GetTagsUseCase {
  late final ReferenceRepository _referenceRepository = inject<ReferenceRepository>();

  GetTagsUseCase();

  /// Executes the use case and returns a list of [ListingTag] objects.
  ///
  /// Throws on failure.
  Future<List<ListingTag>> execute() async {
    return await _referenceRepository.getTags();
  }
}
