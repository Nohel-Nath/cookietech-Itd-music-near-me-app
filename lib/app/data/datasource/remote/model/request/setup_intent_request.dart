import 'package:music_near_me/app/domain/model/setup_intent_purpose.dart';


class SetupIntentRequest {
  final String purpose;

  const SetupIntentRequest({
    required this.purpose,
  });

  factory SetupIntentRequest.fromPurpose(SetupIntentPurpose purpose) {
    return SetupIntentRequest(
      purpose: purpose.value,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'purpose': purpose,
    };
  }

  @override
  String toString() {
    return 'SetupIntentRequest(purpose: $purpose)';
  }
}
