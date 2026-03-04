import 'dart:io';

import 'package:flutter/material.dart';

import 'package:finpath_mobile/finpath_mobile_library.dart';

class ChartPainterCompact2 extends CustomPainter {
  final ChartColors chartColors;
  final ChartConfig chartConfig;
  final double mainHeight;
  final ChartTimeframe? timeframe;
  final ChartInternalConfig? internalConfig;
  final bool isLine;

  Paint gridPaint = Paint()
    ..isAntiAlias = true
    ..filterQuality = FilterQuality.high
    ..strokeWidth = Platform.isAndroid ? 0.3 : 0.1;

  ChartPainterCompact2({
    required this.chartConfig,
    required this.chartColors,
    this.isLine = true,
    required datas,
    isOnTap,
    required this.mainHeight,
    String? locale,
    this.timeframe,
    this.internalConfig,
  }) {
    gridPaint.color = chartColors.gridColor;
  }

  @override
  void paint(Canvas canvas, Size size) {}

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
