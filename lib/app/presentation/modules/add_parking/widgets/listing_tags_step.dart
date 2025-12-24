
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/domain/model/listing_tag.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/view_model/listing_tags_view_model.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/widgets/add_parking_step_header.dart';
import 'package:music_near_me/app/presentation/styles/colors.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ListingTagsStep extends StatefulWidget {
  final ListingTagsViewModel viewModel;
  final VoidCallback? onNext;
  final void Function(List<String> tagIds)? onSave;

  const ListingTagsStep({
    super.key,
    required this.viewModel,
    this.onNext,
    this.onSave,
  });

  @override
  State<ListingTagsStep> createState() => _ListingTagsStepState();
}

class _ListingTagsStepState extends State<ListingTagsStep> {
  bool _showValidation = false;

  @override
  void initState() {
    super.initState();
    // Listen to validation signals
    widget.viewModel.nextSignal.addListener(_onValidateRequested);
  }

  @override
  void dispose() {
    widget.viewModel.nextSignal.removeListener(_onValidateRequested);
    super.dispose();
  }

  void _onValidateRequested() {
    setState(() {
      _showValidation = true;
    });
    _validateAndSubmit();
  }

  bool _validateAndSubmit() {
    if (widget.viewModel.isValid) {
      // Extract tag IDs from selected tags
      final selectedTagIds = widget.viewModel.currentSelectedTags.map((tag) => tag.id).toList();
      widget.onSave?.call(selectedTagIds);
      widget.onNext?.call();
      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: dimen_8.h),

          const AddParkingStepHeader(
            title: 'Describe your parking space',
            description: 'Choose at least 2 tags to describe your parking space. We will use it to help drivers filter out your parking space.',
          ),

          SizedBox(height: dimen_24.h),

          // Tags Section
          MultiStateBuilder(
            states: [
              widget.viewModel.availableTagsState,
              widget.viewModel.selectedTagsState,
            ],
            builder: (context, _, __) {
              final availableTags = widget.viewModel.availableTags;
              final selectedTags = widget.viewModel.selectedTags;

              if (availableTags.isEmpty) {
                return _buildLoadingState();
              }

              return _buildTagsGrid(availableTags, selectedTags);
            },
          ),

          // Validation message
          if (_showValidation && !widget.viewModel.hasMinimumTags)
            Padding(
              padding: EdgeInsets.only(top: dimen_16.h),
              child: Text(
                'Please select at least ${ListingTagsViewModel.minRequiredTags} tags',
                style: context.textTheme.labelSmall?.copyWith(color: context.color.error),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return Container(
      height: 200.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: lightGrey,
        borderRadius: BorderRadius.circular(dimen_12.r),
      ),
      alignment: Alignment.center,
      child: const CircularProgressIndicator(),
    );
  }

  Widget _buildTagsGrid(List<ListingTag> availableTags, List<ListingTag> selectedTags) {
    return Wrap(
      spacing: dimen_12.w,
      runSpacing: dimen_12.h,
      children: availableTags.map((tag) {
        final isSelected = widget.viewModel.isTagSelected(tag);
        return _buildTagChip(tag, isSelected);
      }).toList(),
    );
  }

  Widget _buildTagChip(ListingTag tag, bool isSelected) {
    return GestureDetector(
      onTap: () => widget.viewModel.toggleTag(tag),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(
          horizontal: dimen_20.w,
          vertical: dimen_12.h,
        ),
        decoration: BoxDecoration(
          color: isSelected ? context.color.primary.withValues(alpha: 0.1) : Colors.transparent,
          border: Border.all(
            color: isSelected ? context.color.primary : context.color.primary.withValues(alpha: 0.3),
            width: isSelected ? 2.0 : 1.0,
          ),
          borderRadius: BorderRadius.circular(dimen_24.r),
        ),
        child: Text(
          tag.name,
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.color.primary,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}

