import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:music_near_me/app/utlis/context_ext.dart';




enum UserMode { driver, host }

class ModeSwitchButton extends StatefulWidget {
  final UserMode currentMode;
  final VoidCallback? onTap;
  final bool isEnabled;

  const ModeSwitchButton({
    super.key,
    required this.currentMode,
    this.onTap,
    this.isEnabled = true,
  });

  @override
  State<ModeSwitchButton> createState() => _ModeSwitchButtonState();
}

class _ModeSwitchButtonState extends State<ModeSwitchButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _slideAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    // Set initial position based on current mode
    if (widget.currentMode == UserMode.host) {
      _animationController.value = 1.0;
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.isEnabled ? widget.onTap : null,
      child: Container(
        width: 60.w,
        height: 28.h,
        decoration: BoxDecoration(
          color: _getBackgroundColor(),
          borderRadius: BorderRadius.circular(14.r),
          boxShadow: [
            // Outer shadow
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
            // Inner shadow for neumorphic effect
            BoxShadow(
              color: Colors.white.withValues(alpha: 0.1),
              blurRadius: 3,
              offset: const Offset(0, -1),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Current mode text - centered
            Align(
              child: Padding(
                padding: _getPadding(widget.currentMode),
                child: Center(
                  child: Text(
                    _getModeText(widget.currentMode),
                    style: context.textTheme.bodySmall?.copyWith(
                      color: _getTextColor(),
                      fontWeight: FontWeight.w800,
                      fontSize: 8.sp,
                    ),
                  ),
                ),
              ),
            ),
            // Sliding toggle button
            AnimatedBuilder(
              animation: _slideAnimation,
              builder: (context, child) {
                return Positioned(
                  left: _slideAnimation.value * (60.w - 24.w - 4.w) + 2.w,
                  top: 2.h,
                  child: Container(
                    width: 24.w,
                    height: 24.h,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.15),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Icon(
                        _getModeIcon(widget.currentMode),
                        color: Colors.grey.shade700,
                        size: 12.sp,
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Color _getBackgroundColor() {
    switch (widget.currentMode) {
      case UserMode.driver:
        return Colors.grey.shade100; // Light background for driver
      case UserMode.host:
        return Colors.grey.shade100; // Dark background for host
    }
  }

  Color _getTextColor() {
    switch (widget.currentMode) {
      case UserMode.driver:
        return context.color.primary; // Dark text for light background
      case UserMode.host:
        return context.color.primary; // Light text for dark background
    }
  }

  String _getModeText(UserMode mode) {
    switch (mode) {
      case UserMode.driver:
        return 'Driver';
      case UserMode.host:
        return 'Host';
    }
  }

  EdgeInsets _getPadding(UserMode mode) {
    switch (mode) {
      case UserMode.driver:
        return EdgeInsets.only(left: 24);
      case UserMode.host:
        return EdgeInsets.only(right: 24);
    }
  }

  IconData _getModeIcon(UserMode mode) {
    switch (mode) {
      case UserMode.driver:
        return Icons.directions_car;
      case UserMode.host:
        return Icons.home_work;
    }
  }
}
