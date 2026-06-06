import 'package:flutter/material.dart';

class InputLabel extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    path.moveTo(0, 0);
    path.lineTo(0.8 * size.width, 0);
    path.lineTo(1 * size.width, 1 * size.height);
    path.lineTo(0, 1 * size.height);
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
