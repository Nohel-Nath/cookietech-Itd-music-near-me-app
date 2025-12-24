// lib/models/autocomplete_v1_models.dart

/// Raw Dart models for the Google Places Autocomplete v1 response
/// No code generation or external dependencies required.

/// Top‑level response renamed to PlaceAutocompleteResponse
class PlaceAutocompleteResponse {
  final List<Suggestion> suggestions;

  PlaceAutocompleteResponse({required this.suggestions});

  factory PlaceAutocompleteResponse.fromJson(dynamic json) {
    final list = json['suggestions'] as List<dynamic>?;
    final suggestions = list
        ?.map((e) => Suggestion.fromJson(e as Map<String, dynamic>))
        .toList() ??
        [];
    return PlaceAutocompleteResponse(suggestions: suggestions);
  }

  Map<String, dynamic> toJson() => {
    'suggestions': suggestions.map((e) => e.toJson()).toList(),
  };
}

/// A single autocomplete suggestion: either a place or a query
class Suggestion {
  final PlacePrediction? placePrediction;
  final QueryPrediction? queryPrediction;

  Suggestion({this.placePrediction, this.queryPrediction});

  factory Suggestion.fromJson(Map<String, dynamic> json) {
    return Suggestion(
      placePrediction: json['placePrediction'] != null
          ? PlacePrediction.fromJson(
          json['placePrediction'] as Map<String, dynamic>)
          : null,
      queryPrediction: json['queryPrediction'] != null
          ? QueryPrediction.fromJson(
          json['queryPrediction'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (placePrediction != null) {
      map['placePrediction'] = placePrediction!.toJson();
    }
    if (queryPrediction != null) {
      map['queryPrediction'] = queryPrediction!.toJson();
    }
    return map;
  }
}

/// When Google returns a place match
class PlacePrediction {
  /// Resource name, e.g. "places/ChIJ…"
  final String place;

  /// Google Place ID
  final String placeId;

  /// Display text with match info
  final PredictionText text;

  PlacePrediction({
    required this.place,
    required this.placeId,
    required this.text,
  });

  factory PlacePrediction.fromJson(Map<String, dynamic> json) {
    return PlacePrediction(
      place: json['place'] as String,
      placeId: json['placeId'] as String,
      text: PredictionText.fromJson(json['text'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() => {
    'place': place,
    'placeId': placeId,
    'text': text.toJson(),
  };
}

/// When Google returns a query suggestion
class QueryPrediction {
  /// Display text with match info
  final PredictionText text;

  QueryPrediction({required this.text});

  factory QueryPrediction.fromJson(Map<String, dynamic> json) {
    return QueryPrediction(
      text: PredictionText.fromJson(json['text'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() => {
    'text': text.toJson(),
  };
}

/// Text and matched offsets
class PredictionText {
  /// Full suggestion text
  final String text;

  /// Character offsets where the input matches
  final List<MatchOffset> matches;

  PredictionText({required this.text, required this.matches});

  factory PredictionText.fromJson(Map<String, dynamic> json) {
    final list = json['matches'] as List<dynamic>?;
    final matches = list
        ?.map((e) => MatchOffset.fromJson(e as Map<String, dynamic>))
        .toList() ??
        [];
    return PredictionText(
      text: json['text'] as String,
      matches: matches,
    );
  }

  Map<String, dynamic> toJson() => {
    'text': text,
    'matches': matches.map((e) => e.toJson()).toList(),
  };
}

/// Single match offset
class MatchOffset {
  /// Index in the text where the match ends
  final int endOffset;

  MatchOffset({required this.endOffset});

  factory MatchOffset.fromJson(Map<String, dynamic> json) {
    return MatchOffset(
      endOffset: json['endOffset'] as int,
    );
  }

  Map<String, dynamic> toJson() => {
    'endOffset': endOffset,
  };
}
