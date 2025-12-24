// Custom clipper for the curved white background
import 'package:flutter/cupertino.dart';

class CurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, 40); // from top-left to curve start
    path.quadraticBezierTo(size.width / 2, -40, size.width, 40); // curve
    path.lineTo(size.width, size.height); // right side down
    path.lineTo(0, size.height); // left side up
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}