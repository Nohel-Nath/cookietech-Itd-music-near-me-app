
import 'package:music_near_me/app/presentation/shared/widget/pill.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import '../../../utlis/curve_clipper.dart';


class OnboardingInfoScreen extends StatelessWidget{

  final String title;
  final String questionNo;
  final String timeToAnswer;

  const OnboardingInfoScreen({
    super.key,
    required this.title,
    required this.questionNo,
    required this.timeToAnswer,
  });

  @override
  Widget build(BuildContext context) {

    return PopScope(
        canPop: false,
        child: Scaffold(
          backgroundColor: context.color.primary,
          body: Stack(
            children: [
              // Background Image (full screen)
              Positioned.fill(
                child: Image.asset(
                  AppAssets.bgOnboarding,
                  fit: BoxFit.cover,
                ),
              ),

              Align(
                alignment: Alignment.topCenter,
                child: SafeArea(
                    child: Column(
                      children: [
                        SizedBox(height: dimen_56.h),
                        // Pre-screening pill
                        Pill(text: title),
                        SizedBox(height: dimen_60 .h),
                        Text(
                          questionNo,
                          style: context.textTheme.displayLarge?.copyWith(
                            color: context.color.onPrimary,
                            fontSize: 128.sp,
                          ),
                        ),
                        Text(
                          'Questions',
                          style: context.textTheme.displayMedium?.copyWith(
                              color: context.color.onPrimary,
                              fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    )
                ),
              ),


              // Content at bottom
              Align(
                alignment: Alignment.bottomCenter,
                child: ClipPath(
                  clipper: CurveClipper(),
                  child: Container(
                    width: double.infinity,
                    color: context.color.surface,
                    padding: const EdgeInsets.only(top: dimen_70, bottom: dimen_100),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'It will take around',
                          style: context.textTheme.displayLarge,
                        ),
                        Text(
                          timeToAnswer,
                          style: context.textTheme.displayLarge?.copyWith(
                            color: context.color.secondary,
                          ),
                        ),
                        const SizedBox(height: dimen_24),
                        InkWell(
                          onTap: (){
                            context.pop();
                          },
                          child: SvgPicture.asset(
                            AppAssets.iconsGo,
                            width: dimen_80.w,
                            height: dimen_80.h,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
    );
  }



}