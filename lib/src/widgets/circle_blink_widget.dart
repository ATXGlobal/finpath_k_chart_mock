import 'package:flutter/material.dart';

class CircleBlinkProps {
  final num size;
  final Color color;
  final num opacity;

  const CircleBlinkProps({
    required this.size,
    required this.color,
    required this.opacity,
  });
}

class CircleBlink extends StatelessWidget {
  final Color color;
  final num size;
  final num targetSize;
  final num opacity;
  final Function(CircleBlinkProps) builder;

  const CircleBlink({
    Key? key,
    required this.builder,
    required this.color,
    this.size = 4.0,
    this.targetSize = 10.0,
    this.opacity = 0.2,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
