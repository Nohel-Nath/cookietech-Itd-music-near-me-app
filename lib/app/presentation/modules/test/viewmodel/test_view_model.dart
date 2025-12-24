import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/repository/test_repository.dart';
import 'package:music_near_me/app/presentation/modules/test/viewmodel/test_view_state.dart';
import '../../../../core/state_management/state/state.dart';
import '../../../../domain/model/option.dart';
import '../../../../domain/model/question.dart';
import '../../../../domain/model/test.dart';
import '../../../../domain/model/test_details.dart';
import '../../../../domain/repository/questions_repository.dart';
import '../../../../domain/use_case/logout_use_case.dart';

class TestViewModel extends ViewModel {
  late final _questionRepository = inject<QuestionsRepository>();
  late final _testRepository = inject<TestRepository>();

  Test? test;

  // late TestDetails testDetails;

  List<Question> _questions = [];

  late final MutableState<TestViewState> _state = createMutableState(
    initialValue: const TestViewState(),
  );

  DataState<TestViewState> get state => _state;

  late final CommandState<TestDetails> getTestCommand =
      createCommandState<TestDetails>();

  late final CommandState<void> submitAnswer = createCommandState<void>(
    action: _submit,
  );

  Question? get currentQuestions => _state.value.currentQuestion;

  // Map to store answers grouped by category
  final Map<Question, Option> _allQuestionAnswers = {};

  // Getter for current category answers
  Option? get currentQuestionAnswer =>
      _allQuestionAnswers[_state.value.currentQuestion];

  Future<TestDetails> getTestDetails(Test test) async {
    this.test = test;
    final testDetails = await _questionRepository.getTest(test.testSlug);
    _questions = testDetails.questions ?? [];
    _state.value = _state.value.copyWith(
      testName: testDetails.testName,
      questionCount: testDetails.questionCount,
    );
    _setCurrentQuestion(0);
    return testDetails;
  }

  void _setCurrentQuestion(int index) {
    if (_questions.isNotEmpty && index >= 0 && index < _questions.length) {
      final question = _questions[index];

      _state.value = _state.value.copyWith(
        currentQuestion: question,
        isSubmit: index == _questions.length - 1,
        isFirst: index == 0,
        currentQuestionIndex: index,
        buttonEnabled: _isCurrentQuestionAnswered(),
      );

      if (question.isRequired && currentQuestionAnswer == null) {
        onAnswerSelected(
          question.options.firstWhere((option) {
            return option.score == 0;
          }),
        );
      }
    }
  }

  bool _isCurrentQuestionAnswered() {
    return currentQuestionAnswer != null;
  }

  void next() {
    _setCurrentQuestion(_state.value.currentQuestionIndex + 1);
  }

  void prev() {
    _setCurrentQuestion(_state.value.currentQuestionIndex - 1);
  }

  Future<void> _submit() async {
    await _testRepository.submitTestByTestId(
      test!.testId,
      _allQuestionAnswers,
      10,
    );
  }

  void onAnswerSelected(Option selectedOption) {
    final currentQuestion = _state.value.currentQuestion;

    if (currentQuestion == null) return;

    _allQuestionAnswers[currentQuestion] = selectedOption;

    _state.value = _state.value.copyWith(
      buttonEnabled: _isCurrentQuestionAnswered(),
    );
  }

  late final _logoutUseCase = inject<LogoutUseCase>();

  late final logoutCommand = createCommandState<void>(action: _logout);

  Future<void> _logout() async {
    _logoutUseCase.execute();
  }
}
