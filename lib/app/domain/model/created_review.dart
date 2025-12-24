import 'package:equatable/equatable.dart';

import 'package:music_near_me/app/domain/model/booking_review.dart';

class CreatedReview extends Equatable {
  final bool success;
  final String message;
  final BookingReview review;

  const CreatedReview({
    required this.success,
    required this.message,
    required this.review,
  });

  @override
  List<Object?> get props => [success, message, review];

  @override
  String toString() {
    return 'CreatedReview(success: $success, message: $message, reviewId: ${review.id})';
  }
}
