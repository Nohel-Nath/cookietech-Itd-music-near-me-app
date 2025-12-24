import 'package:flutter/material.dart';

class ShimmerLoading extends StatefulWidget {
  const ShimmerLoading({
    super.key,
    required this.isLoading,
    required this.child,
    required this.shimmerChild,
  });

  final bool isLoading;
  final Widget child;
  final Widget shimmerChild;

  @override
  State<ShimmerLoading> createState() => _ShimmerLoadingState();
}

class _ShimmerLoadingState extends State<ShimmerLoading>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  static const _shimmerGradient = LinearGradient(
    colors: [
      Color(0xFFEBEBF4),
      Color(0xFFF4F4F4),
      Color(0xFFEBEBF4),
    ],
    stops: [0.1, 0.3, 0.4],
    begin: Alignment(-1.0, -0.3), // Tilted up
    end: Alignment(1.0, 0.3),     // Tilted down
    tileMode: TileMode.clamp,
  );

  @override
  Widget build(BuildContext context) {
    if (!widget.isLoading) return widget.child;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return ShaderMask(
          blendMode: BlendMode.srcATop,
          shaderCallback: (bounds) {
            final double dx = bounds.width * 2 * _controller.value - bounds.width;

            // Create the tilted shimmer stripe and shift it horizontally
            return _shimmerGradient.createShader(
              Rect.fromLTWH(
                dx,                // horizontal shift
                0,                 // vertical stays fixed
                bounds.width,      // keep same width as the widget
                bounds.height,
              ),
            );
          },
          child: widget.shimmerChild,
        );
      },
    );
  }
}
