import 'package:flutter/material.dart';

import 'package:finpath_mobile/finpath_mobile_library.dart';

class DrawTextData<T> {
  final Canvas canvas;
  final T data;
  final double dx;
  final int? index;
  final ChartPositionSelectedModel? selected;

  const DrawTextData({
    required this.canvas,
    required this.data,
    required this.dx,
    this.index,
    this.selected,
  });
}

abstract class BaseChartRenderer<T> {
  num maxValue, minValue;
  late double scaleY;
  double scaleX;
  double topPadding;
  Rect? wrapChartRect;
  Rect chartRect;
  Paint chartPaint = Paint()
    ..isAntiAlias = true
    ..filterQuality = FilterQuality.high
    ..strokeWidth = 1.0;
  Paint gridPaint = Paint()
    ..isAntiAlias = true
    ..filterQuality = FilterQuality.high
    ..strokeWidth = 0.5;
  final ChartConfig chartConfig;

  BaseChartRenderer({
    this.wrapChartRect,
    required this.chartRect,
    required this.maxValue,
    required this.minValue,
    required this.topPadding,
    required this.scaleX,
    required Color gridColor,
    required this.chartConfig,
  });

  void drawBg(Canvas canvas, Size size);

  void drawGrid(
    Canvas canvas,
    int gridRows,
    int gridColumns, {
    List<KLineEntity>? data,
  });

  void drawText(DrawTextData<T> data);

  void drawVerticalText(Canvas canvas, TextStyle textStyle, int gridRows);

  void drawChart(
    T lastPoint,
    T curPoint,
    double lastX,
    double curX,
    Size size,
    Canvas canvas, [
    int? index,
  ]);
}
