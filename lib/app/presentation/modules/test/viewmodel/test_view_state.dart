import 'package:music_near_me/app/domain/model/question.dart';

class TestViewState {
  final bool isSubmit;
  final bool isFirst;
  final bool buttonEnabled;
  final Question? currentQuestion;
  final int currentQuestionIndex;
  final String testName;
  final int questionCount;

  const TestViewState({
    this.isSubmit = false,
    this.isFirst = false,
    this.buttonEnabled = false,
    this.currentQuestion,
    this.currentQuestionIndex = 0,
    this.testName = '',
    this.questionCount = 0,
  });

  TestViewState copyWith({
    bool? isSubmit,
    bool? isFirst,
    bool? buttonEnabled,
    Question? currentQuestion,
    int? currentQuestionIndex,
    String? testName,
    int? questionCount,
  }) {
    return TestViewState(
      isSubmit: isSubmit ?? this.isSubmit,
      isFirst: isFirst ?? this.isFirst,
      buttonEnabled: buttonEnabled ?? this.buttonEnabled,
      currentQuestion: currentQuestion ?? this.currentQuestion,
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      testName: testName ?? this.testName,
      questionCount: questionCount ?? this.questionCount,
    );
  }
}
