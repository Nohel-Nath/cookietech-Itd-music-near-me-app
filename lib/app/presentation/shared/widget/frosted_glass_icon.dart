import 'dart:ui';
import 'package:flutter/material.dart';

class FrostedIconButton extends StatefulWidget {
  final Widget child;
  final VoidCallback onPressed;
  final double size;
  final double blurAmount;
  final Color backgroundColor;
  final bool enableReflection;

  const FrostedIconButton({
    super.key,
    required this.child,
    required this.onPressed,
    this.size = 48,
    this.blurAmount = 10,
    this.backgroundColor = const Color(0x3300457C), // bluish tint
    this.enableReflection = true,
  });

  @override
  State<FrostedIconButton> createState() => _FrostedIconButtonState();
}

class _FrostedIconButtonState extends State<FrostedIconButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    _animation = Tween<double>(begin: -1.0, end: 2.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    if (widget.enableReflection) {
      _startLoop();
    }
  }

  void _startLoop() async {
    while (mounted) {
      await _controller.forward();
      await Future<void>.delayed(const Duration(seconds: 2)); // short pause
      _controller.reset();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildReflection() {
    return Positioned.fill(
      child: ClipOval(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (_, __) {
            return Transform.rotate(
              angle: -0.6,
              child: FractionalTranslation(
                translation: Offset(_animation.value, 0),
                child: Container(
                  width: widget.size * 1.5,
                  height: widget.size,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.white.withValues(alpha: 0.0),
                        Colors.white.withValues(alpha: 0.25),
                        Colors.white.withValues(alpha: 0.0),
                      ],
                      stops: const [0.3, 0.5, 0.7],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          ClipOval(
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: widget.blurAmount,
                sigmaY: widget.blurAmount,
              ),
              child: InkWell(
                onTap: widget.onPressed,
                customBorder: const CircleBorder(),
                child: Container(
                  width: widget.size,
                  height: widget.size,
                  decoration: BoxDecoration(
                    color: widget.backgroundColor,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: widget.child,
                ),
              ),
            ),
          ),
          if (widget.enableReflection) _buildReflection(),
        ],
      ),
    );
  }
}
