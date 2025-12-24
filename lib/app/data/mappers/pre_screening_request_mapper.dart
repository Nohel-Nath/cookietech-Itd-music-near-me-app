
import 'package:music_near_me/app/data/datasource/remote/model/request/pre_screening_request.dart';
import 'package:music_near_me/app/domain/model/category.dart';
import 'package:music_near_me/app/domain/model/option.dart';
import 'package:music_near_me/app/domain/model/question.dart';


class PreScreeningRequestMapper {
  static SubmitAnswersRequest toRequest(Map<Category, Map<Question, Option>> categoryAnswers) {
    final List<QuestionAnswerRequest> answers = [];

    categoryAnswers.forEach((category, questionAnswers) {
      if (questionAnswers.isNotEmpty) {
        final List<String> answerValues = questionAnswers.entries
            .map((entry) => entry.value.label)
            .toList();

        answers.add(
          QuestionAnswerRequest(
            slug: category.slug,
            answers: answerValues,
          ),
        );
      }
    });



    return SubmitAnswersRequest(answers: answers);
  }
} 