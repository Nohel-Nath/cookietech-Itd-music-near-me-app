import 'package:music_near_me/app/data/datasource/remote/model/response/setup_intent_response.dart';
import 'package:music_near_me/app/domain/model/setup_intent.dart';

extension SetupIntentResponseMapper on SetupIntentResponse {
  /// Maps a [SetupIntentResponse] (DTO) to the Domain [SetupIntent] entity.
  SetupIntent toSetupIntent() {
    return SetupIntent(
      clientSecret: clientSecret ?? '',
      setupIntentId: setupIntentId ?? '',
    );
  }
}
