class SubmitTestRequest {
  final String testId;
  final List<AnswerRequest> answers;
  final int totalScore;
  final int completionTimeMinutes;

  const SubmitTestRequest({
    required this.testId,
    required this.answers,
    required this.totalScore,
    required this.completionTimeMinutes,
  });

  Map<String, dynamic> toJson() {
    return {
      'test_id': testId,
      'answers': answers.map((a) => a.toJson()).toList(),
      'total_score': totalScore,
      'completion_time_minutes': completionTimeMinutes,
    };
  }

  @override
  String toString() {
    return 'SubmitTestRequest(testId: $testId, totalScore: $totalScore, '
        'completionTimeMinutes: $completionTimeMinutes, answers: $answers)';
  }
}

class AnswerRequest {
  final String questionText;
  final String answer;
  final int score;
  final Map<String, dynamic> optionData;

  const AnswerRequest({
    required this.questionText,
    required this.answer,
    required this.score,
    required this.optionData,
  });

  Map<String, dynamic> toJson() {
    return {
      'question_text': questionText,
      'answer': answer,
      'score': score,
      'option_data': optionData,
    };
  }

  @override
  String toString() {
    return 'AnswerRequest(questionText: "$questionText", answer: "$answer", '
        'score: $score, optionData: $optionData)';
  }
}
