class QuestionAnswerRequest {
  final String slug;
  final List<String> answers;

  QuestionAnswerRequest({
    required this.slug,
    required this.answers,
  });

  Map<String, dynamic> toJson() => {
    'slug': slug,
    'answers': answers,
  };
}

class SubmitAnswersRequest {
  final List<QuestionAnswerRequest> answers;

  SubmitAnswersRequest({required this.answers});

  Map<String, dynamic> toJson() => {
    'answers': answers.map((e) => e.toJson()).toList(),
  };
}
