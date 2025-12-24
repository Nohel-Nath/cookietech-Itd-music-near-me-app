
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/auth_state.dart';
import 'package:music_near_me/app/domain/use_case/check_auth_status_use_case.dart';
import 'package:music_near_me/app/domain/use_case/update_onboarding_status_use_case.dart';
import 'package:music_near_me/app/presentation/modules/onboarding/model/onboarding_page_model.dart';
import 'package:flutter/material.dart';

class OnboardingViewModel extends ViewModel {
  final PageController pageController = PageController();

  late final MutableState<int> currentPage = createMutableState(
    initialValue: 0,
  );

  final List<OnboardingPageModel> pages = [
    OnboardingPageModel(
      title: 'Find Perfect Parking Spots Instantly',
      description:
          'Discover available parking spaces near your destination with real-time updates. No more circling around looking for a spot - we\'ve got you covered.',
    ),
    OnboardingPageModel(
      title: 'Book & Pay Seamlessly',
      description:
          'Reserve your parking spot in advance and pay securely through the app. Skip the hassle of coins and parking meters with our contactless payment system.',
    ),
    OnboardingPageModel(
      title: 'Earn Money from Your Driveway',
      description:
          'Turn your unused parking space into a source of income. List your driveway, garage, or parking spot and start earning money from day one.',
    ),
  ];

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  void nextPage() {
    pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeIn,
    );
  }

  void previousPage() {
    pageController.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeIn,
    );
  }

  late final CheckAuthStatusUseCase _checkAuthStatusUseCase =
      inject<CheckAuthStatusUseCase>();

  late final UpdateOnboardingStatusUseCase _updateOnboardingStatusUseCase =
      inject<UpdateOnboardingStatusUseCase>();

  late final CommandState<AuthState> updateOnboardingStatusCommand =
      createCommandState(action: _updateOnboardingStatus);

  // Future<AuthState> _checkAuthStatus() async {
  //   return await _checkAuthStatusUseCase.execute(forceRefresh: false);
  // }

  Future<AuthState> _updateOnboardingStatus() async{
    await _updateOnboardingStatusUseCase(isOnboarded: true);
    return await _checkAuthStatusUseCase.execute(forceRefresh: false);
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}
