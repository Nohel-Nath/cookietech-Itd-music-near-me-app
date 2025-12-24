import 'package:flutter/foundation.dart';

@immutable
class PlaceAutocompleteRequest {
  final String input;

  const PlaceAutocompleteRequest({
    required this.input,
  });

  Map<String, dynamic> toJson() {
    return {
      'input': input,
    };
  }
}
