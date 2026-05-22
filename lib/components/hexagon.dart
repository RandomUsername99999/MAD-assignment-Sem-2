import 'package:flutter/material.dart';

class Hexagon extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    //Top Edge
    path.moveTo(size.width * 0.2, 0);
    path.lineTo(size.width * 0.8, 0);
    //Middle Right Edge
    path.lineTo(size.width, size.height * 0.5);
    //Bottom Edge
    path.lineTo(size.width * 0.8, size.height);
    path.lineTo(size.width * 0.2, size.height);
    //Middle Left Edge
    path.lineTo(0, size.height * 0.5);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
