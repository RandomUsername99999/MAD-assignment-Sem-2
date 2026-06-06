import 'package:flutter/material.dart';

class Semicircle extends CustomClipper<Path> {
  const Semicircle();

  @override
  Path getClip(Size size) {
    final path = Path();

    path.moveTo(0, size.height); //start
    path.lineTo(size.width, size.height); //circle diameter line drawn
    path.arcToPoint(
      Offset(0, size.height),
      radius: Radius.circular(size.width / 2),
      clockwise: false,
    ); //circumference drawn

    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant Semicircle oldClipper) => false;
}
