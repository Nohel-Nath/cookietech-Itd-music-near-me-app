import 'package:music_near_me/app/data/datasource/remote/model/response/question_category_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/question_response.dart';
import 'package:music_near_me/app/domain/model/category.dart';
import 'package:music_near_me/app/domain/model/option.dart';
import 'package:music_near_me/app/domain/model/question.dart';

import '../../domain/model/test_details.dart' show TestDetails;

extension OptionResponseDtoMapper on OptionResponse /* DTO */ {
  /// Map DTO Option → domain Option
  Option toDomain() {
    return Option(
      value: value!,
      label: label!,
      score: score!,
      color: color,
      isTextArea: isTextArea!,
    );
  }
}

// --- QUESTION MAPPING ---
extension QuestionResponseMapper on QuestionResponse /* DTO */ {
  /// Map DTO Question → domain Question
  Question toDomain() {
    // convert string → enum
    final qt = QuestionType.values.firstWhere(
          (e) => e.name == questionType,
      orElse: () => QuestionType.yes_no,
    );

    return Question(
      questionText: questionText!,
      questionDescription: questionDescription,
      questionType: qt,
      options: options!.map((o) => o.toDomain()).toList(),
      isActive: isActive!,
      isRequired: isRequired!,
    );
  }
}

// --- CATEGORY MAPPING (for nesting) ---
extension QuestionsCategoryResponseMapper on QuestionsCategoryResponse /* DTO */ {
  /// Map this DTO node → domain.Category
  Category toCategoryDomain() {
    return Category(
      id: category.id,
      name: category.name,
      slug: category.slug,
      title: category.title,
      questions: questions?.map((q) => q.toDomain()).toList(),
    );
  }

  /// Map entire DTO tree → domain.Test
  TestDetails toTestDomain() {
    // root-level questions
    final rootQuestions = questions?.map((q) => q.toDomain()).toList();

    // nested categories
    final subcats = subcategories
        .map((child) => child.toCategoryDomain())
        .toList();

    return TestDetails(
      id: category.id,
      testName: category.title,
      questionCount: category.count ?? 0,
      timeToTake: category.description,
      categories: subcats,
      questions: rootQuestions,
    );
  }
}
