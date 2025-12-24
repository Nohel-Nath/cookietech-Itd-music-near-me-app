import 'package:music_near_me/app/domain/model/option.dart';
import 'package:music_near_me/app/domain/model/question.dart';

import '../model/test.dart';

/// Repository for test-related operations
abstract class TestRepository {
  /// Fetches all tests for the authenticated user
  Future<List<Test>> getMyTests();

  /// Fetches all tests for the authenticated user
  Future<List<Test>> getMyIncompleteIntakes();

  /// Fetches all tests for the authenticated user
  Future<void> submitTestByTestId(
    String testId,
    Map<Question, Option> answers,
    int completionTimeInMinute,
  );
}
