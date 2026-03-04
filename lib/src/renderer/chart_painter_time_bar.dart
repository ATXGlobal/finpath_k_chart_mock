import 'package:flutter/material.dart';

import 'package:finpath_mobile/finpath_mobile_library.dart';

import 'package:finpath_k_chart/finpath_k_chart.dart';

class ChartPainterTimeBar extends CustomPainter {
  static get maxScrollX => 0.0;
  int fixedLength;
  final ChartColors chartColors;
  final ChartConfig chartConfig;
  final double mainHeight;
  final DrawingObjectModel? drawingObject;

  Paint gridPaint = Paint()
    ..isAntiAlias = true
    ..filterQuality = FilterQuality.high
    ..strokeWidth = 0.3;

  ChartPainterTimeBar(
    this.chartConfig,
    this.chartColors, {
    required datas,
    required scaleX,
    required scrollX,
    required selectX,
    required selectY,
    required xFrontPadding,
    this.fixedLength = 2,
    required this.mainHeight,
    String? locale,
    bool isOnTap = false,
    bool isTapShowInfoDialog = false,
    this.drawingObject,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // TODO: implement paint
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
