import 'dart:async' show StreamSink;
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import 'package:finpath_mobile/finpath_mobile_library.dart';

import 'package:finpath_k_chart/finpath_k_chart.dart';

class ChartPainterLoading extends CustomPainter {
  static get maxScrollX => 0.0;
  StreamSink<InfoWindowEntity?>? sink;
  StreamSink<NowPriceEntity?>? nowPriceSink;
  final ChartColors chartColors;
  final ChartConfig chartConfig;
  final bool hideGrid;
  final VerticalTextAlignment verticalTextAlignment;
  final double mainHeight;
  final Function(InfoWindowEntity? entity)? onPoint;
  final ChartTimeframe? timeframe;
  final bool isYtd;
  final ChartInternalConfig? internalConfig;
  final List<int> maVolPeriods;
  final ui.Image? watermarkImage;

  Paint gridPaint = Paint()
    ..isAntiAlias = true
    ..filterQuality = FilterQuality.high
    ..strokeWidth = Platform.isAndroid ? 0.3 : 0.1;

  ChartPainterLoading(
    this.chartConfig,
    this.chartColors, {
    required datas,
    required scaleX,
    required scrollX,
    required isLongPress,
    required xFrontPadding,
    isOnTap,
    isTapShowInfoDialog,
    required this.verticalTextAlignment,
    this.sink,
    this.nowPriceSink,
    bool isLine = false,
    this.hideGrid = false,
    required this.mainHeight,
    String? locale,
    bool useCompact = false,
    this.onPoint,
    this.timeframe,
    this.isYtd = false,
    selectX,
    selectY,
    this.internalConfig,
    this.maVolPeriods = const [],
    this.watermarkImage,
  });

  @override
  void paint(Canvas canvas, Size size) {}

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
