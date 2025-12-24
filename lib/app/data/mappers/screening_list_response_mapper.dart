import 'package:music_near_me/app/data/datasource/remote/model/response/screening_list_response.dart';
import 'package:music_near_me/app/domain/model/screening_list.dart';

extension ScreeningListResponseMapper on ScreeningListResponse {
  /// Maps a [ProfileResponse] (DTO) to the Domain [Profile] entity.
  ScreeningList toScreeningList() {
    return ScreeningList();
  }
}