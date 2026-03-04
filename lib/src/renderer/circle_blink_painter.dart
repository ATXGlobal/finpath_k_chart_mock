import 'package:flutter/material.dart';

class CircleBlinkPainter extends CustomPainter {
  final double dx;
  final double dy;
  final double size;
  final double targetSize;
  final Color color;
  final Color targetColor;
  final bool outerAnimation;

  CircleBlinkPainter({
    required this.dx,
    required this.dy,
    required this.color,
    required this.targetColor,
    this.size = 2.0,
    this.targetSize = 10.0,
    this.outerAnimation = true,
  });

  @override
  void paint(Canvas canvas, Size size) {}

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
