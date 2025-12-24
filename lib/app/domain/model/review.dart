import 'package:equatable/equatable.dart';

class Review extends Equatable {
  final String id;
  final String listingId;
  final String userId;
  final String userName;
  final String? userProfileImage;
  final double rating;
  final String comment;
  final String createdAt;
  final bool isVerified;
  final List<String> photos;

  const Review({
    required this.id,
    required this.listingId,
    required this.userId,
    required this.userName,
    this.userProfileImage,
    required this.rating,
    required this.comment,
    required this.createdAt,
    required this.isVerified,
    required this.photos,
  });

  @override
  List<Object?> get props => [
        id,
        listingId,
        userId,
        userName,
        userProfileImage,
        rating,
        comment,
        createdAt,
        isVerified,
        photos,
      ];

  @override
  String toString() {
    return 'Review(id: $id, userName: $userName, rating: $rating)';
  }
}
