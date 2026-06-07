import 'package:flutter/material.dart';

class ChevronClipper extends CustomClipper<Path> {
  final bool isFirst;
  final bool isLast;
  ChevronClipper({this.isFirst = false, this.isLast = false});

  @override
  Path getClip(Size size) {
    const double overlap = 15.0;
    Path path = Path();

    path.moveTo(0, 0);
    if (!isLast) {
      path.lineTo(size.width - overlap, 0);
      path.lineTo(size.width, size.height / 2);
      path.lineTo(size.width - overlap, size.height);
    } else {
      path.lineTo(size.width, 0);
      path.lineTo(size.width, size.height);
    }
    path.lineTo(0, size.height);

    if (!isFirst) {
      path.lineTo(overlap, size.height / 2);
    }

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}
