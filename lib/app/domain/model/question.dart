import 'package:music_near_me/app/domain/model/option.dart';

enum QuestionType{
  yes_no,
  slider
}

/// Question model (standalone)
class Question {
  final String questionText;
  final String? questionDescription;
  final QuestionType questionType;
  final List<Option> options;
  final bool isActive;
  final bool isRequired;

  Question({
    required this.questionText,
    required this.questionDescription,
    required this.questionType,
    required this.options,
    required this.isActive,
    required this.isRequired,
  });

  @override
  String toString() {
    return 'Question(questionText: $questionText, questionType: $questionType, '
        'options: $options, isActive: $isActive, isRequired: $isRequired)';
  }
}