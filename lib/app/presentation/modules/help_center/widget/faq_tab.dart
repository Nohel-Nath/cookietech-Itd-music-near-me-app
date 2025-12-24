  
import 'package:music_near_me/app/domain/model/faq.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FaqTab extends StatefulWidget {
  final HelpCenterFaqData? faqData;
  final BoxDecoration Function()? onCardDecoration;

  const FaqTab({
    super.key,
    required this.faqData,
    this.onCardDecoration,
  });

  @override
  State<FaqTab> createState() => _FaqTabState();
}

class _FaqTabState extends State<FaqTab> {
  int _selectedCategoryIndex = 0;
  int _expandedFaqIndex = 0; // First FAQ item is expanded by default

  @override
  Widget build(BuildContext context) {
    final faqData = widget.faqData;
    
    if (faqData == null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 60.w,
              height: 60.h,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    context.color.primary.withValues(alpha: 0.1),
                    context.color.tertiary.withValues(alpha: 0.05),
                  ],
                ),
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Icon(
                Icons.help_outline,
                size: 30.sp,
                color: context.color.primary,
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              'Loading FAQs...',
              style: context.textTheme.titleMedium?.copyWith(
                color: context.color.tertiary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            context.color.surface,
            context.color.surface.withValues(alpha: 0.95),
          ],
        ),
      ),
      child: SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            // Category Chips
            _buildCategoryChips(),
            SizedBox(height: 24.h),

            // FAQ Items
            _buildFAQItems(faqData),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            context.color.primary.withValues(alpha: 0.1),
            context.color.tertiary.withValues(alpha: 0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: context.color.primary.withValues(alpha: 0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: context.color.primary.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 50.w,
            height: 50.h,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  context.color.primary,
                  context.color.primary.withValues(alpha: 0.8),
                ],
              ),
              borderRadius: BorderRadius.circular(12.r),
              boxShadow: [
                BoxShadow(
                  color: context.color.primary.withValues(alpha: 0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(
              Icons.help_outline,
              color: Colors.white,
              size: 24.sp,
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Frequently Asked Questions',
                  style: context.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: context.color.tertiary,
                    fontSize: 18.sp,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  'Find answers to common questions',
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.color.outline,
                    fontSize: 14.sp,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChips() {
    final categories = ['All', 'Services', 'General', 'Account'];
    
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: categories.asMap().entries.map((entry) {
          final index = entry.key;
          final category = entry.value;
          final isSelected = index == _selectedCategoryIndex;

          return GestureDetector(
            onTap: () {
              if (mounted) {
                setState(() {
                  _selectedCategoryIndex = index;
                  _expandedFaqIndex = -1; // Reset expanded FAQ
                });
              }
            },
            child: Container(
              margin: EdgeInsets.only(right: 12.w),
              padding: EdgeInsets.symmetric(
                horizontal: 20.w,
                vertical: 12.h,
              ),
              decoration: BoxDecoration(
                gradient: isSelected
                    ? LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          context.color.primary,
                          context.color.primary.withValues(alpha: 0.8),
                        ],
                      )
                    : null,
                color: isSelected ? null : Colors.white,
                borderRadius: BorderRadius.circular(30.r),
                border: Border.all(
                  color: isSelected
                      ? context.color.primary
                      : context.color.outline.withValues(alpha: 0.2),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: isSelected
                        ? context.color.primary.withValues(alpha: 0.2)
                        : Colors.black.withValues(alpha: 0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                category,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: isSelected ? Colors.white : context.color.tertiary,
                  fontWeight: FontWeight.w600,
                  fontSize: 14.sp,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildFAQItems(HelpCenterFaqData faqData) {
    // Get the appropriate FAQ category based on selected index
    FaqCategoryData selectedCategory;
    switch (_selectedCategoryIndex) {
      case 1:
        selectedCategory = faqData.services;
        break;
      case 2:
        selectedCategory = faqData.general;
        break;
      case 3:
        selectedCategory = faqData.account;
        break;
      default:
        selectedCategory = faqData.all;
    }

    final faqs = selectedCategory.faqs;

    if (faqs.isEmpty) {
      return Container(
        padding: EdgeInsets.all(32.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: context.color.outline.withValues(alpha: 0.2),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              width: 60.w,
              height: 60.h,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    context.color.primary.withValues(alpha: 0.1),
                    context.color.tertiary.withValues(alpha: 0.05),
                  ],
                ),
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Icon(
                Icons.search_off,
                size: 30.sp,
                color: context.color.primary,
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              'No FAQs found',
              style: context.textTheme.titleMedium?.copyWith(
                color: context.color.tertiary,
                fontWeight: FontWeight.w600,
                fontSize: 16.sp,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Try selecting a different category',
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.color.outline,
                fontSize: 14.sp,
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: faqs.asMap().entries.map((entry) {
        final index = entry.key;
        final faq = entry.value;
        final isExpanded = index == _expandedFaqIndex;

        return Container(
          margin: EdgeInsets.only(bottom: 16.h),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white,
                Colors.white.withValues(alpha: 0.95),
              ],
            ),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: isExpanded
                  ? context.color.primary.withValues(alpha: 0.3)
                  : context.color.outline.withValues(alpha: 0.15),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: isExpanded
                    ? context.color.primary.withValues(alpha: 0.1)
                    : Colors.black.withValues(alpha: 0.04),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
              BoxShadow(
                color: isExpanded
                    ? context.color.primary.withValues(alpha: 0.05)
                    : Colors.black.withValues(alpha: 0.02),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: ExpansionTile(
            tilePadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
            childrenPadding: EdgeInsets.only(bottom: 16.h),
            title: Text(
              faq.question,
              style: context.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: context.color.tertiary,
                fontSize: 16.sp,
              ),
            ),
            trailing: Container(
              width: 32.w,
              height: 32.h,
              decoration: BoxDecoration(
                color: isExpanded
                    ? context.color.primary.withValues(alpha: 0.1)
                    : context.color.outline.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Icon(
                isExpanded
                    ? Icons.keyboard_arrow_up
                    : Icons.keyboard_arrow_down,
                color: isExpanded
                    ? context.color.primary
                    : context.color.outline,
                size: 20.sp,
              ),
            ),
            initiallyExpanded: isExpanded,
            onExpansionChanged: (expanded) {
              if (mounted) {
                setState(() {
                  _expandedFaqIndex = expanded ? index : -1;
                });
              }
            },
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
            ),
            collapsedShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
            ),
            children: [
              // Divider with gradient
              Container(
                margin: EdgeInsets.symmetric(horizontal: 20.w),
                height: 1,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      context.color.outline.withValues(alpha: 0.2),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 0),
                child: Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: context.color.surface.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: context.color.outline.withValues(alpha: 0.1),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    faq.answer,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.color.tertiary,
                      height: 1.6,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

