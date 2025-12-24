
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';

class RatingReviewsViewModel extends ViewModel {
  // Rating state
  late final MutableState<int> selectedRating = createMutableState<int>(initialValue: 0);

  // Review text state
  late final MutableState<String> reviewText = createMutableState<String>(initialValue: '');

  // Computed properties
  int get rating => selectedRating.value;
  String get review => reviewText.value;
  bool get isValidRating => rating > 0;
  bool get isValidReview => review.trim().isNotEmpty;
  bool get canSubmit => isValidRating;
  
  // Character count for review text
  int get characterCount => review.length;
  bool get isCharacterLimitExceeded => characterCount > 500;

  void setRating(int rating) {
    selectedRating.value = rating;
  }

  void setReviewText(String text) {
    reviewText.value = text;
  }

  String getRatingText(int rating) {
    switch (rating) {
      case 1:
        return 'Poor';
      case 2:
        return 'Fair';
      case 3:
        return 'Good';
      case 4:
        return 'Very Good';
      case 5:
        return 'Excellent';
      default:
        return '';
    }
  }

  void resetForm() {
    selectedRating.value = 0;
    reviewText.value = '';
  }
}
