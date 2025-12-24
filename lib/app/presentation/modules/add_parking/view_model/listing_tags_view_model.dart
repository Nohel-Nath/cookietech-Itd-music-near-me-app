
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/listing_tag.dart';
import 'package:music_near_me/app/domain/use_case/get_tags_use_case.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/view_model/step_flow_mixin.dart';
import 'package:music_near_me/app/utlis/log.dart';



class ListingTagsViewModel extends ViewModel with StepFlowMixin {
  late final GetTagsUseCase _tagsUseCase = inject<GetTagsUseCase>();

  // Available tags from API
  final MutableState<List<ListingTag>> _availableTags = MutableState<List<ListingTag>>(initialValue: []);
  List<ListingTag> get availableTags => _availableTags.value;
  MutableState<List<ListingTag>> get availableTagsState => _availableTags;

  // Selected tags by user
  final MutableState<List<ListingTag>> _selectedTags = MutableState<List<ListingTag>>(initialValue: []);
  List<ListingTag> get selectedTags => _selectedTags.value;
  MutableState<List<ListingTag>> get selectedTagsState => _selectedTags;

  // Constants
  static const int minRequiredTags = 2;
  static const int maxAllowedTags = 10; // Allow many selections

  // Validation
  bool get hasMinimumTags => _selectedTags.value.length >= minRequiredTags;
  bool get isValid => hasMinimumTags;
  int get selectedTagsCount => _selectedTags.value.length;

  @override
  void onInit() {
    _initializeTags();
    super.onInit();
  }

  void _initializeTags() async {
    _tagsUseCase
        .execute()
        .then((tags) {
          _availableTags.value = tags;
          
          // If we have pre-populated tag IDs, check if they exist in the API response
          if (_prePopulatedTagIds.isNotEmpty) {
            _handlePrePopulatedTags();
          }
        })
        .catchError((dynamic error, StackTrace stackTrace) {
          Log.error(error);
        });
  }

  // Store pre-populated tag IDs for when API data arrives
  final Set<String> _prePopulatedTagIds = {};

  // Set pre-populated tag IDs (called from edit mode)
  void setPrePopulatedTagIds(List<String> tagIds) {
    _prePopulatedTagIds.clear();
    _prePopulatedTagIds.addAll(tagIds);
    
    // If tags are already loaded, handle them immediately
    if (_availableTags.value.isNotEmpty) {
      _handlePrePopulatedTags();
    }
  }

  // Handle pre-populated tags when API data is available
  void _handlePrePopulatedTags() {
    for (final tagId in _prePopulatedTagIds) {
      // Check if the tag exists in the API response
      if (_availableTags.value.any((tag) => tag.id == tagId)) {
        final tag = _availableTags.value.firstWhere((tag) => tag.id == tagId);
        toggleTag(tag);
      }
      // If not found, discard it (don't add to selection)
    }
    // Clear the pre-populated IDs after handling
    _prePopulatedTagIds.clear();
  }

  // Toggle tag selection
  void toggleTag(ListingTag tag) {
    final currentTags = List<ListingTag>.from(_selectedTags.value);
    
    if (currentTags.any((selectedTag) => selectedTag.id == tag.id)) {
      // Remove tag if already selected
      currentTags.removeWhere((selectedTag) => selectedTag.id == tag.id);
    } else {
      // Add tag if not selected
      currentTags.add(tag);
    }
    
    _selectedTags.value = currentTags;
  }

  // Check if tag is selected
  bool isTagSelected(ListingTag tag) {
    return _selectedTags.value.any((selectedTag) => selectedTag.id == tag.id);
  }

  // Clear all selections
  void clearAllTags() {
    _selectedTags.value = [];
  }

  // Get current selected tags for saving
  List<ListingTag> get currentSelectedTags => _selectedTags.value;
}
