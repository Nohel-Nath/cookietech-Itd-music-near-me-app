import 'package:flutter/material.dart';
import 'animated_cogology_painter.dart';
import 'animated_cogology_util.dart';

class AnimatedCogology extends StatefulWidget {
  final VoidCallback? onAnimationCompleted;
  final double width;
  final double height;

  const AnimatedCogology({
    this.onAnimationCompleted,
    this.width = 400,
    this.height = 200,
    super.key,
  });

  @override
  State<AnimatedCogology> createState() => _AnimatedCogologyState();
}

class _AnimatedCogologyState extends State<AnimatedCogology>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final AnimatedCogologyUtil util;

  @override
  void initState() {
    super.initState();
    util = AnimatedCogologyUtil(Size(widget.width, widget.height));
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..forward();

    _animationController.addStatusListener(_animationStatusListener);
  }

  @override
  void dispose() {
    _animationController.removeStatusListener(_animationStatusListener);
    _animationController.dispose();
    super.dispose();
  }

  void _animationStatusListener(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      widget.onAnimationCompleted?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return CustomPaint(
          size: Size(widget.width, widget.height),
          painter: AnimatedCogologyPainter(
            progress: _animationController.value,
            util: util,
          ),
        );
      },
    );
  }
} 