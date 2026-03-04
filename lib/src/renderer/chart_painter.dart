import 'dart:async' show StreamSink;
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import 'package:finpath_mobile/finpath_mobile_library.dart';

import 'package:finpath_k_chart/finpath_k_chart.dart';

class ChartPainter extends CustomPainter {
  static get maxScrollX => 0.0;
  BaseChartRenderer? mSecondaryRd;
  StreamSink<InfoWindowEntity?>? sink;
  final List<RecommendationArticleModel>? recoList;
  final Map<String, ui.Image>? imageCache;
  StreamSink<NowPriceEntity?>? nowPriceSink;
  Color? upColor, dnColor;
  Color? ma5Color, ma10Color, ma30Color;
  Color? volColor;
  Color? macdColor, difColor, deaColor, jColor;
  final ChartColors chartColors;
  late Paint selectPointPaint, selectorBorderPaint, nowPricePaint;
  final ChartConfig chartConfig;
  final bool hideGrid;
  final bool showNowPrice;
  final VerticalTextAlignment verticalTextAlignment;
  final ui.Image? watermarkImage;
  final List<String> subIndicators;
  final List<String> mainIndicators;
  final List<int> maDayList;
  final List<int> emaDayList;
  Map<String, int> bollPeriods;
  Map<String, int> macdPeriods;
  final List<int> rsiPeriods;
  final List<int> maVolPeriods;
  final double mainHeight;
  final EventData? selectedEvent;
  final CodeLogModel? selectedCodeLog;
  final PortfolioLogModel? selectedPortLog;
  final RecomChartMapData? selectedRecom;

  final ChartInternalConfig? internalConfig;
  final MasterRecomMapModel masterMap;
  final RecomByTimeMapModel recomByTime;

  Paint gridPaint = Paint()
    ..isAntiAlias = true
    ..filterQuality = FilterQuality.high
    ..strokeWidth = Platform.isAndroid ? 0.5 : 0.7;

  final bool drawModeEnable;
  final DrawMode? drawMode;
  final double drawStartX;
  final double drawStartY;

  ChartPainter(
    this.chartConfig,
    this.chartColors, {
    required datas,
    required dataPlus,
    required scaleX,
    required scrollX,
    required isLongPass,
    required selectX,
    required selectY,
    required xFrontPadding,
    isOnTap,
    isTapShowInfoDialog,
    required this.verticalTextAlignment,
    this.sink,
    this.nowPriceSink,
    bool isLine = false,
    this.hideGrid = false,
    this.showNowPrice = true,
    this.watermarkImage,
    this.maDayList = const [],
    this.emaDayList = const [],
    this.bollPeriods = const {},
    this.macdPeriods = const {},
    this.rsiPeriods = const [],
    this.maVolPeriods = const [],
    this.subIndicators = const [],
    this.mainIndicators = const [],
    required this.mainHeight,
    String? locale,
    this.selectedEvent,
    this.selectedCodeLog,
    this.selectedPortLog,
    this.selectedRecom,
    this.drawMode,
    this.drawModeEnable = false,
    this.drawStartX = 0.0,
    this.drawStartY = 0.0,
    this.internalConfig,
    this.recoList = const [],
    this.imageCache,
    this.masterMap = const {},
    this.recomByTime = const {},
  });

  @override
  void paint(ui.Canvas canvas, ui.Size size) {}

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
