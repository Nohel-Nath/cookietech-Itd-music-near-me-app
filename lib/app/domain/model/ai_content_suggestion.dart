import 'package:equatable/equatable.dart';

class AiContentSuggestion extends Equatable {
  final String title;
  final String description;

  const AiContentSuggestion({
    required this.title,
    required this.description,
  });

  @override
  List<Object?> get props => [title, description];

  @override
  String toString() => 'AiContentSuggestion(title: $title, description: $description)';
}
