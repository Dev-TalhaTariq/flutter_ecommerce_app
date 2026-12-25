import 'package:flutter/material.dart';

class HomepageCurve extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, size.height);

    final leftCurve = Offset(0, size.height - 20);
    final leftLastCurve = Offset(30, size.height - 20);
    path.quadraticBezierTo(
      leftCurve.dx,
      leftCurve.dy,
      leftLastCurve.dx,
      leftLastCurve.dy,
    );

    final middleLine = Offset(0, size.height - 20);
    final secondMiddleLine = Offset(size.width - 30, size.height - 20);
    path.quadraticBezierTo(
      middleLine.dx,
      middleLine.dy,
      secondMiddleLine.dx,
      secondMiddleLine.dy,
    );

    final rightCurve = Offset(size.width, size.height - 20);
    final rightLastCurve = Offset(size.width, size.height);
    path.quadraticBezierTo(
      rightCurve.dx,
      rightCurve.dy,
      rightLastCurve.dx,
      rightLastCurve.dy,
    );

    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => true;
}
