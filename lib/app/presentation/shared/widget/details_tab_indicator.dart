import 'package:flutter/material.dart';

class DetailsTabIndicator extends Decoration {
  final Color color;
  final double width;

  const DetailsTabIndicator({
    required this.color,
    required this.width,
  });

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    return _DetailsTabIndicatorPainter(color: color, width: width);
  }
}

class _DetailsTabIndicatorPainter extends BoxPainter {
  final Color color;
  final double width;

  _DetailsTabIndicatorPainter({
    required this.color,
    required this.width,
  });

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    final Rect rect = offset & configuration.size!;
    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final double indicatorWidth = width;
    final double left = rect.center.dx - (indicatorWidth / 2);
    final double top = rect.bottom - 3;
    final double right = left + indicatorWidth;
    final double bottom = rect.bottom;

    canvas.drawRect(Rect.fromLTRB(left, top, right, bottom), paint);
  }
}
