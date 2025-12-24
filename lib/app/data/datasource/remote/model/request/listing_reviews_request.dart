class ListingReviewsRequest {
  final String listingId;
  final String reviewType;

  const ListingReviewsRequest({
    required this.listingId,
    required this.reviewType,
  });

  Map<String, dynamic> toJson() {
    return {
      'listing_id': listingId,
      'review_type': reviewType,
    };
  }
}
