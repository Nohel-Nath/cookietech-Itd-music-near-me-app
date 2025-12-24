
import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/domain/model/auth_state.dart';
import 'package:music_near_me/app/presentation/modules/onboarding/view_model/onboarding_view_model.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/auth_state_route_extension.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:music_near_me/app/presentation/modules/onboarding/widget/onboarding_shape_clipper.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ScreenState<OnboardingScreen> {
  late final viewModel = factoryViewModel(() => OnboardingViewModel());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.tertiary,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          TextButton(
            onPressed: _navigateToNextScreen,
            child: Text(
              'Skip',
              style: context.textTheme.bodyLarge?.copyWith(
                color: context.color.onPrimary,
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          _buildImageCarousel(),
          Positioned(left: 0, right: 0, bottom: 0, child: _buildFooter()),
        ],
      ),
    );
  }

  Widget _buildImageCarousel() {
    return PageView.builder(
      controller: viewModel.pageController,
      itemCount: viewModel.pages.length,
      onPageChanged: viewModel.onPageChanged,
      itemBuilder: (context, index) {
        return _buildOnboardingImage(index);
      },
    );
  }

  Widget _buildOnboardingImage(int index) {
    String imagePath;
    switch (index) {
      case 0:
        imagePath = 'assets/images/onboarding_1.png';
        break;
      case 1:
        imagePath = 'assets/images/onboarding_2.png';
        break;
      case 2:
        imagePath = 'assets/images/onboarding_3.png';
        break;
      default:
        imagePath = 'assets/images/onboarding_1.png';
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 20.h),
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.64,
        child: Image.asset(
          imagePath,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            // Fallback to SVG if PNG not found
            return SvgPicture.asset(AppAssets.phonePreview, fit: BoxFit.contain);
          },
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return ClipPath(
      clipper: OnboardingShapeClipper(),
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: dimen_24.h,
        ).copyWith(top: dimen_60.h),
        decoration: BoxDecoration(
          color: context.color.onPrimary,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 20.0,
              offset: const Offset(0, -5),
              spreadRadius: 0,
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 40.0,
              offset: const Offset(0, -10),
              spreadRadius: 0,
            ),
          ],
        ),
        child: Column(
          children: [
            StateBuilder(
              state: viewModel.currentPage,
              builder: (context, currentPage, _) {
                final page = viewModel.pages[currentPage];
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: dimen_24.w),
                  child: Column(
                    children: [
                      _buildHighlightedTitle(page.title),
                      SizedBox(height: dimen_16.h),
                      Text(
                        page.description,
                        textAlign: TextAlign.center,
                        style: context.textTheme.bodyLarge?.copyWith(
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            SizedBox(height: dimen_32.h),
            _buildControls(),
            SizedBox(height: dimen_20.h),
          ],
        ),
      ),
    );
  }

  Widget _buildControls() {
    return StateBuilder(
      state: viewModel.currentPage,
      builder: (context, currentPage, _) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: dimen_24.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (currentPage > 0)
                _buildNavButton(
                  Icons.arrow_back,
                  onPressed: () => viewModel.previousPage(),
                )
              else
                SizedBox(width: 48.r),
              _buildPageIndicator(currentPage),
              _buildNavButton(
                Icons.arrow_forward,
                onPressed: () {
                  if (currentPage < viewModel.pages.length - 1) {
                    viewModel.nextPage();
                  } else {
                    _navigateToNextScreen();
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildNavButton(IconData icon, {VoidCallback? onPressed}) {
    final bool isEnabled = onPressed != null;
    return CircleAvatar(
      radius: 24.r,
      backgroundColor: isEnabled ? context.color.primary : Colors.grey.shade200,
      child: IconButton(
        icon: Icon(icon, color: isEnabled ? Colors.white : Colors.grey),
        onPressed: onPressed,
      ),
    );
  }

  Widget _buildPageIndicator(int currentPage) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        viewModel.pages.length,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: EdgeInsets.symmetric(horizontal: dimen_4.w),
          height: 8.h,
          width: currentPage == index ? 24.w : 8.w,
          decoration: BoxDecoration(
            color:
                currentPage == index
                    ? context.color.primary
                    : Colors.grey.shade300,
            borderRadius: BorderRadius.circular(dimen_4.r),
          ),
        ),
      ),
    );
  }

  Widget _buildHighlightedTitle(String title) {
    // Define important words to highlight for each title
    final highlightedWords = _getHighlightedWords(title);
    
    if (highlightedWords.isEmpty) {
      return Text(
        title,
        textAlign: TextAlign.center,
        style: context.textTheme.headlineSmall?.copyWith(
          fontWeight: FontWeight.bold,
        ),
      );
    }

    final words = title.split(' ');
    final spans = <TextSpan>[];

    for (int i = 0; i < words.length; i++) {
      final word = words[i];
      final isHighlighted = highlightedWords.contains(word.toLowerCase());
      
      spans.add(
        TextSpan(
          text: word,
          style: context.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: isHighlighted ? context.color.primary : null,
          ),
        ),
      );
      
      // Add space between words (except for the last word)
      if (i < words.length - 1) {
        spans.add(const TextSpan(text: ' '));
      }
    }

    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(children: spans),
    );
  }

  List<String> _getHighlightedWords(String title) {
    switch (title) {
      case 'Find Perfect Parking Spots Instantly':
        return ['perfect', 'instantly'];
      case 'Book & Pay Seamlessly':
        return ['book', 'pay', 'seamlessly'];
      case 'Earn Money from Your Driveway':
        return ['earn', 'money'];
      default:
        return [];
    }
  }

  void _navigateToNextScreen() {
    viewModel.updateOnboardingStatusCommand.execute(
      onSuccess: (AuthState authState) {
        final routeName = authState.routeName;

        if (routeName != null) {
          context.goNamed(routeName,extra: authState.extra);
          return;
        }
      },
    );
  }
}
