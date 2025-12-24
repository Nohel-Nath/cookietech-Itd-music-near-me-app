import 'package:music_near_me/app/domain/model/category.dart';
import 'package:music_near_me/app/domain/model/question.dart';


class TestDetails {
  final String id;
  final String testName;
  final int questionCount;
  final String timeToTake;
  final List<Category>? categories;
  final List<Question>? questions;

  TestDetails({
    required this.id,
    required this.testName,
    required this.questionCount,
    required this.timeToTake,
    this.categories,
    this.questions,
  });

  @override
  String toString() {
    return 'Test(testName: $testName, questionCount: $questionCount, '
        'timeToTake: $timeToTake, categories: $categories, questions: $questions)';
  }
}
