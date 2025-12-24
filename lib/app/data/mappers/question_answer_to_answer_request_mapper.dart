import '../../domain/model/option.dart';
import '../../domain/model/question.dart';
import '../datasource/remote/model/request/submit_test_request.dart';

SubmitTestRequest mapToSubmitTestRequest({
  required String testId,
  required Map<Question, Option> allQuestionAnswers,
  required int completionTimeMinutes,
}) {
  final answers = allQuestionAnswers.entries.map((entry) {
    final question = entry.key;
    final option = entry.value;

    return AnswerRequest(
      questionText: question.questionText,
      answer: option.label,
      score: option.score,
      optionData: {
        'value': option.value,
        'color': option.color,
        'is_text_area': option.isTextArea,
      },
    );
  }).toList();

  final totalScore = answers.fold<int>(0, (sum, item) => sum + item.score);

  return SubmitTestRequest(
    testId: testId,
    answers: answers,
    totalScore: totalScore,
    completionTimeMinutes: completionTimeMinutes,
  );
}