import 'package:music_near_me/app/domain/model/test.dart';
import 'package:music_near_me/app/presentation/modules/test/viewmodel/test_view_model.dart';
import 'package:music_near_me/app/presentation/modules/test/viewmodel/test_view_state.dart';
import 'package:music_near_me/app/presentation/shared/widget/decision_dialog.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/utlis/route_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../core/base/screen_state.dart';
import '../../../core/state_management/builders/viewmodel_listenable_builder.dart';
import '../../../core/state_management/result/result.dart';
import '../../../domain/model/option.dart';
import '../../../domain/model/question.dart';
import '../../../domain/model/test_details.dart';
import '../../../routes/app_routes.dart';
import '../../shared/widget/loader.dart';
import '../../shared/widget/screening_slider/screening_slider.dart';
import '../../shared/widget/secondary_button.dart';
import '../../shared/widget/test_header.dart';
import '../../shared/widget/yes_no_toggle.dart';
import '../../styles/dimens.dart';
import '../onboarding_info/onboarding_info_screen.dart';

class TestScreen extends StatefulWidget {
  final Test test;

  const TestScreen({super.key, required this.test});

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends ScreenState<TestScreen> {
  late final viewModel = factoryViewModel(() => TestViewModel());

  @override
  void initState() {
    if (widget.test.testSlug != 'concussion') {
      viewModel.getTestCommand
          .executeExact(
            action: () {
              return viewModel.getTestDetails(widget.test);
            },
          )
          .then((value) {
            if (value is Ok<TestDetails> && mounted) {
              final data = value.value;
              _showOnboardingInfoDialog(
                context,
                title: data.testName,
                questionNo: data.questionCount.toString(),
                timeToAnswer: data.timeToTake,
              );
            }
          });
    }

    super.initState();
  }

  void _showOnboardingInfoDialog(
    BuildContext context, {
    required String title,
    required String questionNo,
    required String timeToAnswer,
  }) {
    context.pushDialog(
      routeName: AppRoutes.onboardingInfo.name,
      // useSafeArea: true,
      barrierDismissible: false,
      isFullScreenDialog: true,
      builder: (context) => OnboardingInfoScreen(
        title: title,
        questionNo: questionNo,
        timeToAnswer: timeToAnswer,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: ViewModelListenableBuilder(
        viewModel: viewModel,
        builder: (_, _) {
          if (viewModel.getTestCommand.isLoading) {
            return const Scaffold(
              body: Center(child: Loader(size: dimen_56)),
            );
          } else {
            final Question? question = viewModel.currentQuestions;
            final TestViewState state = viewModel.state.value;
            final Option? answer = viewModel.currentQuestionAnswer;

            return Scaffold(
              body: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(height: dimen_20.h),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: dimen_16.w),
                      child: TestHeader(
                        title: state.testName,
                        currentPage: state.currentQuestionIndex + 1,
                        totalPages: state.questionCount,
                        onBack: state.isFirst
                            ? _onLogoutAction
                            : () {
                                viewModel.prev();
                              },
                      ),
                    ),
                    SizedBox(height: dimen_36.h),
                    if (question != null) ...[
                      Expanded(
                        child: question.questionType == QuestionType.slider
                            ? _getSliderQuestion(question, answer)
                            : question.questionType == QuestionType.yes_no
                            ? _getYesNoQuestion(question, answer)
                            : const Center(
                                child: Text('Unknown question type!'),
                              ),
                      ),
                    ] else ...[
                      const Expanded(
                        child: Center(child: Text('No Question Found!')),
                      ),
                    ],
                    const SizedBox(height: 20),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        vertical: dimen_10.h,
                        horizontal: dimen_24.w,
                      ),
                      child: SizedBox(
                        height: dimen_56.h,
                        child: viewModel.state.value.isSubmit
                            ? _getSubmitButton()
                            : _getNextButton(),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
        },
      ),
    );
  }

  Widget _getSliderQuestion(Question question, Option? answer) {
    return Column(
      children: [
        Text(
          question.questionText,
          style: context.textTheme.bodyLarge,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: dimen_36.h),
        Expanded(
          flex: 8,
          child: ScoreSlider(
            options: question.options,
            onOptionSelected: _updateSelectedStatus,
            // sliderWidth: 70.0,
            // trackWidth: 10.0,
            // thumbRadius: 22.0,
            emojiSize: dimen_48,
            selectedOption: answer,
          ),
        ),
      ],
    );
  }

  void _updateSelectedStatus(Option option, int index) {
    viewModel.onAnswerSelected(option);
  }

  Widget _getYesNoQuestion(Question question, Option? answer) {
    return Column(
      children: [
        Text(question.questionText, style: context.textTheme.bodyLarge),
        SizedBox(height: dimen_24.h),
        if (question.questionDescription != null)
          Html(
            data: question.questionDescription,
            style: {
              'body': Style(
                fontSize: FontSize.large,
                color: context.color.surfaceDim,
              ),
              'ul': Style(margin: Margins.symmetric(vertical: 5)),
              'li': Style(padding: HtmlPaddings.only(bottom: 5)),
            },
          ),
        const Expanded(child: SizedBox()),
        YesNoToggle(
          value: answer?.value.toLowerCase() == 'yes',
          onChanged: (value) {
            if (value) {
              viewModel.onAnswerSelected(
                question.options.firstWhere((option) {
                  return option.value.toLowerCase() == 'yes';
                }),
              );
            } else {
              viewModel.onAnswerSelected(
                question.options.firstWhere((option) {
                  return option.value.toLowerCase() == 'no';
                }),
              );
            }
          },
        ),
      ],
    );
  }

  void _onLogoutAction() {
    context.showDecisionDialog(
      title: 'Are you sure?',
      description: 'You will be logged out!',
      positiveButtonText: 'Cancel',
      negativeButtonText: 'Log out',
      onPositivePressed: () {},
      onNegativePressed: () async {
        final response = await viewModel.logoutCommand.execute();
        response?.when(
          onSuccess: (value) {
            context.pop(true);
          },
        );
      },
    );
  }

  Widget _getSubmitButton() {
    return SecondaryButton(
      borderRadius: 14,
      onPressed: () {
        context.showDecisionDialog(
          title: 'Are you sure?',
          description: 'If you submit it can not be changed!',
          positiveButtonText: 'Submit',
          negativeButtonText: 'Cancel',
          onPositivePressed: () async {
            final value = await viewModel.submitAnswer.execute();
            value?.when(
              onSuccess: (value) {
                context.pop();
              },
            );
          },
          onNegativePressed: () {},
        );
      },
      child: Text(
        'Submit',
        style: context.textTheme.labelLarge?.copyWith(
          color: context.color.surface,
        ),
      ),
    );
  }

  Widget _getNextButton() {
    return SecondaryButton(
      borderRadius: 14,
      onPressed: () {
        viewModel.next();
      },
      child: Text(
        'Next',
        style: context.textTheme.labelLarge?.copyWith(
          color: context.color.surface,
        ),
      ),
    );
  }
}
