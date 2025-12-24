import '../model/test_details.dart';

abstract class QuestionsRepository{
  Future<TestDetails> getTest(String slug);
}