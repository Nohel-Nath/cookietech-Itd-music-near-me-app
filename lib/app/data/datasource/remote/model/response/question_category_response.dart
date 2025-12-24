import 'package:music_near_me/app/data/datasource/remote/model/response/question_response.dart';



/// Unified Category model
class CategoryResponse {
  final String id;
  final String name;
  final String slug;
  final String title;
  final String? subTitle;
  final int? count;
  final String description;
  final DateTime createdAt;
  final DateTime updatedAt;

  CategoryResponse({
    required this.id,
    required this.name,
    required this.slug,
    required this.title,
    this.subTitle,
    this.count,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CategoryResponse.fromJson(Map<String, dynamic> json) {
    return CategoryResponse(
      id: json['id'] as String,
      name: json['name'] as String,
      slug: json['slug'] as String,
      title: json['title'] as String,
      subTitle: json['sub_title'] as String?,
      count: json['count'] as int?,
      description: json['description'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'slug': slug,
    'title': title,
    'sub_title': subTitle,
    if (count != null) 'count': count,
    'description': description,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
  };
}

/// Wrapper linking a Category with its nested subcategories and standalone Questions
class QuestionsCategoryResponse {
  final CategoryResponse category;
  final List<QuestionsCategoryResponse> subcategories;
  final List<QuestionResponse>? questions;

  QuestionsCategoryResponse({
    required this.category,
    required this.subcategories,
    this.questions,
  });

  factory QuestionsCategoryResponse.fromJson(Map<String, dynamic> json) {
    // Determine key for Category vs Subcategory
    final Map<String, dynamic> catJson =
    (json.containsKey('category') ? json['category'] : json['subcategory'])
    as Map<String, dynamic>;

    return QuestionsCategoryResponse(
      category: CategoryResponse.fromJson(catJson),
      subcategories: (json['subcategories'] as List<dynamic>?)
          ?.map((e) => QuestionsCategoryResponse.fromJson(e as Map<String, dynamic>))
          .toList() ??
          [],
      questions: json['questions'] != null
          ? (json['questions'] as List<dynamic>)
          .map((e) => QuestionResponse.fromJson(e as Map<String, dynamic>))
          .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'category': category.toJson(),
    if (subcategories.isNotEmpty)
      'subcategories': subcategories.map((e) => e.toJson()).toList(),
    if (questions != null)
      'questions': questions!.map((e) => e.toJson()).toList(),
  };
}
