import 'package:music_near_me/app/data/datasource/remote/model/response/create_listing_response.dart';
  

class GetListingsResponse {
  final List<ListingData> listings;
  final int total;
  final int page;
  final int size;
  final bool hasNext;
  final bool hasPrev;

  const GetListingsResponse({
    required this.listings,
    required this.total,
    required this.page,
    required this.size,
    required this.hasNext,
    required this.hasPrev,
  });

  factory GetListingsResponse.fromJson(dynamic json) {
    return GetListingsResponse(
      listings: (json['listings'] as List<dynamic>?)
              ?.map((listing) => ListingData.fromJson(listing))
              .toList() ??
          [],
      total: json['total'] as int? ?? 0,
      page: json['page'] as int? ?? 1,
      size: json['size'] as int? ?? 20,
      hasNext: json['has_next'] as bool? ?? false,
      hasPrev: json['has_prev'] as bool? ?? false,
    );
  }
}
