import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
  
import 'package:music_near_me/app/utlis/context_ext.dart';


enum ChipVariant {
  filled,
  outlined,
  soft,
}

class EnhancedChip extends StatelessWidget {
  final String label;
  final ChipVariant variant;
  final VoidCallback? onTap;
  final Widget? icon;
  final Color? customColor;
  final bool isSelected;
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;

  const EnhancedChip({
    super.key,
    required this.label,
    this.variant = ChipVariant.soft,
    this.onTap,
    this.icon,
    this.customColor,
    this.isSelected = false,
    this.padding,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final primaryColor = customColor ?? context.color.primary;
    
    // Define color variations based on variant and selection state
    Color backgroundColor;
    Color borderColor;
    Color textColor;
    
    switch (variant) {
      case ChipVariant.filled:
        backgroundColor = isSelected 
            ? primaryColor 
            : primaryColor.withValues(alpha: 0.1);
        borderColor = primaryColor;
        textColor = isSelected 
            ? Colors.white 
            : primaryColor;
        break;
      case ChipVariant.outlined:
        backgroundColor = isSelected 
            ? primaryColor.withValues(alpha: 0.1)
            : Colors.transparent;
        borderColor = primaryColor.withValues(alpha: isSelected ? 1.0 : 0.6);
        textColor = primaryColor;
        break;
      case ChipVariant.soft:
        backgroundColor = primaryColor.withValues(alpha: isSelected ? 0.15 : 0.08);
        borderColor = primaryColor.withValues(alpha: isSelected ? 0.3 : 0.2);
        textColor = primaryColor;
        break;
    }

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOutCubic,
        padding: padding ?? EdgeInsets.symmetric(
          horizontal: 12.w,
          vertical: 8.h,
        ),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius ?? 20.r),
          border: Border.all(
            color: borderColor,
            width: 1.2,
          ),
          boxShadow: isSelected ? [
            BoxShadow(
              color: primaryColor.withValues(alpha: 0.2),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ] : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              icon!,
              SizedBox(width: 6.w),
            ],
            Text(
              label,
              style: context.textTheme.bodySmall?.copyWith(
                color: textColor,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class EnhancedChipGroup extends StatelessWidget {
  final List<String> items;
  final String title;
  final ChipVariant variant;
  final Widget? Function(String)? iconBuilder;
  final double? spacing;
  final double? runSpacing;
  final EdgeInsetsGeometry? padding;

  const EnhancedChipGroup({
    super.key,
    required this.items,
    required this.title,
    this.variant = ChipVariant.soft,
    this.iconBuilder,
    this.spacing,
    this.runSpacing,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTitle(context),
          SizedBox(height: 12.h),
          _buildChipsWrap(context),
        ],
      ),
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 4.w,
          height: 20.h,
          decoration: BoxDecoration(
            color: context.color.primary,
            borderRadius: BorderRadius.circular(2.r),
          ),
        ),
        SizedBox(width: 8.w),
        Text(
          title,
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: context.color.onSurface,
          ),
        ),
      ],
    );
  }

  Widget _buildChipsWrap(BuildContext context) {
    return Wrap(
      spacing: spacing ?? 8.w,
      runSpacing: runSpacing ?? 8.h,
      children: items.map((item) {
        return EnhancedChip(
          label: item,
          variant: variant,
          icon: iconBuilder?.call(item),
        );
      }).toList(),
    );
  }
}
