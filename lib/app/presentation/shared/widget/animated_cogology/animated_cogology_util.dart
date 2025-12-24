import 'package:flutter/material.dart';

class AnimatedCogologyUtil {
  final Size size;
  late final List<Path> paths;
  late final List<Shader> shaders;
  late final Paint paint;
  late final double totalPathLength;
  late final double _scaleX;
  late final double _scaleY;

  AnimatedCogologyUtil(this.size) {
    _initialize();
  }

  void _initialize() {
    _scaleX = size.width / 800;  // Base width
    _scaleY = size.height / 400;  // Base height
    paths = _createPaths();
    shaders = _createShaders();
    paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8 * _scaleX  // Scale stroke width
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    totalPathLength = _calculateTotalLength();
  }

  List<Path> _createPaths() {
    final List<Path> paths = [];
    
    // Letter C
    final cPath = Path()
      ..moveTo(150 * _scaleX, 220 * _scaleY)
      ..cubicTo(
        150 * _scaleX, 180 * _scaleY,  // control point 1
        180 * _scaleX, 160 * _scaleY,  // control point 2
        220 * _scaleX, 160 * _scaleY,  // end point
      );
    paths.add(cPath);

    // Letter O
    final oPath = Path()
      ..addOval(
        Rect.fromCenter(
          center: Offset(280 * _scaleX, 190 * _scaleY),
          width: 50 * _scaleX,
          height: 50 * _scaleY,
        ),
      );
    paths.add(oPath);

    // Letter G
    final gPath = Path()
      ..moveTo(350 * _scaleX, 220 * _scaleY)
      ..cubicTo(
        350 * _scaleX, 180 * _scaleY,  // control point 1
        380 * _scaleX, 160 * _scaleY,  // control point 2
        420 * _scaleX, 160 * _scaleY,  // end point
      )
      ..lineTo(420 * _scaleX, 190 * _scaleY);
    paths.add(gPath);

    // Letter O
    final o2Path = Path()
      ..addOval(
        Rect.fromCenter(
          center: Offset(480 * _scaleX, 190 * _scaleY),
          width: 50 * _scaleX,
          height: 50 * _scaleY,
        ),
      );
    paths.add(o2Path);

    // Letter L
    final lPath = Path()
      ..moveTo(530 * _scaleX, 160 * _scaleY)
      ..lineTo(530 * _scaleX, 220 * _scaleY)
      ..lineTo(560 * _scaleX, 220 * _scaleY);
    paths.add(lPath);

    // Letter O
    final o3Path = Path()
      ..addOval(
        Rect.fromCenter(
          center: Offset(620 * _scaleX, 190 * _scaleY),
          width: 50 * _scaleX,
          height: 50 * _scaleY,
        ),
      );
    paths.add(o3Path);

    // Letter G
    final g2Path = Path()
      ..moveTo(690 * _scaleX, 220 * _scaleY)
      ..cubicTo(
        690 * _scaleX, 180 * _scaleY,  // control point 1
        720 * _scaleX, 160 * _scaleY,  // control point 2
        760 * _scaleX, 160 * _scaleY,  // end point
      )
      ..lineTo(760 * _scaleX, 190 * _scaleY);
    paths.add(g2Path);

    // Letter Y
    final yPath = Path()
      ..moveTo(800 * _scaleX, 160 * _scaleY)
      ..lineTo(830 * _scaleX, 190 * _scaleY)
      ..lineTo(830 * _scaleX, 220 * _scaleY)
      ..moveTo(830 * _scaleX, 190 * _scaleY)
      ..lineTo(860 * _scaleX, 160 * _scaleY);
    paths.add(yPath);

    return paths;
  }

  List<Shader> _createShaders() {
    final List<Shader> shadersList = [];
    final blue = const Color(0xFF0066CC);

    for (int i = 0; i < paths.length; i++) {
      shadersList.add(
        LinearGradient(
          colors: [blue, blue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ).createShader(
          Rect.fromPoints(
            Offset.zero,
            Offset(size.width, size.height),
          ),
        ),
      );
    }

    return shadersList;
  }

  double _calculateTotalLength() {
    double total = 0.0;
    for (final path in paths) {
      final pathMetrics = path.computeMetrics().toList();
      total += pathMetrics.fold(0.0, (sum, metric) => sum + metric.length);
    }
    return total;
  }
} 