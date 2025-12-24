  
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TestHeader extends StatelessWidget {
  final String title;
  final int currentPage;
  final int totalPages;
  final void Function()? onBack;

  const TestHeader({
    super.key,
    required this.title,
    required this.currentPage,
    required this.totalPages,
    this.onBack
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: onBack,
          child: SvgPicture.asset(AppAssets.iconsLeftRound),
        ),
        SizedBox(width: dimen_4.w),
        Expanded(child: _buildTitle(context)),
        _buildPageIndicator(context),
      ],
    );
  }
  

  Widget _buildTitle(BuildContext context) {
    return Text(
      title,
      textAlign: TextAlign.start,
      style: context.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w800,
      ),
    );
  }

  Widget _buildPageIndicator(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xffE8DDD9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        '$currentPage of $totalPages',
        style: context.textTheme.labelLarge?.copyWith(
          color: context.color.primary,
        ),
      ),
    );
  }
}
