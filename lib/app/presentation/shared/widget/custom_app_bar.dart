  
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final bool centerTitle;
  final bool showBackButton;
  final VoidCallback? onBack;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final double? elevation;

  const CustomAppBar({
    super.key,
    this.title,
    this.centerTitle = false,
    this.showBackButton = true,
    this.onBack,
    this.actions,
    this.backgroundColor,
    this.elevation,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor ?? context.color.surface,
      scrolledUnderElevation: 0.0,
      elevation: elevation ?? 0.0,
      automaticallyImplyLeading: false,
      leading: showBackButton
          ? Padding(
              padding: EdgeInsets.only(left: dimen_12.w),
              child: CircleIconButton(
                borderColor: context.color.tertiary,
                iconColor: context.color.tertiary,
                icon: Icons.arrow_back,
                onPressed: onBack ?? () => Navigator.of(context).maybePop(),
              ),
            )
          : null,
      title:
          title != null
              ? Text(
                title!,
                style: context.textTheme.titleLarge?.copyWith(
                  fontSize: dimen_16.sp,
                  color: context.color.tertiary,
                ),
              )
              : null,
      centerTitle: centerTitle,
      actions: actions,
      titleSpacing: showBackButton ? 0 : dimen_16.w,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class CircleIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final double size;
  final double iconSize;
  final Color? backgroundColor;
  final Color? iconColor;
  final Color? borderColor;

  const CircleIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.size = 40,
    this.iconSize = 20,
    this.backgroundColor,
    this.iconColor,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final Color bg = backgroundColor ?? Colors.white;
    final Color fg = iconColor ?? Colors.black.withValues(alpha: 0.7);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        customBorder: const CircleBorder(),
        child: Container(
          width: size.w,
          height: size.w,
          decoration: BoxDecoration(
            color: bg,
            shape: BoxShape.circle,
            border: Border.all(
              color: borderColor ?? Colors.black.withValues(alpha: 0.06),
              width: 1,
            ),
          ),
          alignment: Alignment.center,
          child: Icon(
            icon,
            size: iconSize.sp,
            color: fg,
          ),
        ),
      ),
    );
  }
}
