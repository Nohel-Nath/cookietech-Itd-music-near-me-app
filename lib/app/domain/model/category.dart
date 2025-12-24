import 'package:music_near_me/app/domain/model/question.dart';

/// Unified Category model
class Category {
  final String id;
  final String name;
  final String slug;
  final String title;
  final List<Question>? questions;

  Category({
    required this.id,
    required this.name,
    required this.slug,
    required this.title,
    required this.questions
  });

  @override
  String toString() {
    return 'Category(name: $name, slug: $slug, title: $title, questions: $questions)';
  }
}
