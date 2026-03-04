import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import 'package:finpath_mobile/finpath_mobile_library.dart';

import 'package:finpath_k_chart/finpath_k_chart.dart';

class KChartWidget extends StatelessWidget {
  final String chartTag;
  final bool canDraw;
  final KChartController? controller;
  final List<KLineEntity> datas;
  final bool isLine;
  final bool isTapShowInfoDialog;
  final bool hideGrid;
  final bool showNowPrice;
  final bool showInfoDialog;
  final Map<String, ChartTranslations> translations;
  final String? locale;
  final bool isLandscape;

  final int flingTime;
  final num flingRatio;
  final Curve flingCurve;
  final ChartColors chartColors;
  final ChartConfig chartConfig;
  final VerticalTextAlignment verticalTextAlignment;
  final num dialogMargin;
  final bool showWatermark;
  final ui.Image? watermarkImage;

  final List<String> subIndicators;
  final List<String> mainIndicators;
  final List<int> maDayList;
  final List<int> emaDayList;
  final List<int> maVolPeriods;
  final Map<String, int> bollPeriods;
  final Map<String, int> macdPeriods;
  final List<int> rsiPeriods;

  final double mainHeight;

  final bool? scrollToRight;

  final Widget Function(InfoWindowEntity?)? windowInfoBuilder;
  final Function(InfoWindowEntity?)? onPointerChanged;
  final Function(bool)? onLoadMore;
  final Function(bool)? isOnDrag;
  final Widget Function()? watermarkBuilder;
  final Function(List<EventData> data)? onEventTap;
  final Future<void> Function(List<PortfolioLogModel> data)? onPortfolioLogTap;
  final Function(MasterRecomMapModel)? onRecoTap;
  final Future<void> Function(List<CodeLogModel> data)? onSymbolLogTap;

  final bool enableDrag;
  final bool enableScale;
  final bool keepZoom;

  final bool loading;
  final bool isInTrade;
  final SymbolInfo symbolInfo;
  final ChartTimeframe? interval;
  final bool isAutoScale;
  final bool withBlinkAnimation;
  final Map<String, ui.Image>? imageCache;
  final MasterRecomMapModel masterMap;
  final RecomByTimeMapModel recomByTime;
  final bool syncMultiCharts;

  const KChartWidget({
    super.key,
    required this.chartTag,
    this.canDraw = true,
    required this.datas,
    required this.symbolInfo,
    required this.chartConfig,
    required this.chartColors,
    this.isLine = false,
    this.isTapShowInfoDialog = true,
    this.hideGrid = false,
    this.showNowPrice = true,
    this.showInfoDialog = true,
    this.translations = kChartTranslations,
    this.locale,
    this.onLoadMore,
    this.flingTime = 600,
    this.flingRatio = 1,
    this.flingCurve = Curves.decelerate,
    this.isOnDrag,
    this.verticalTextAlignment = VerticalTextAlignment.left,
    this.dialogMargin = 0.0,
    this.showWatermark = false,
    this.watermarkBuilder,
    this.watermarkImage,
    this.subIndicators = const [],
    this.mainIndicators = const [],
    this.maDayList = const [],
    this.emaDayList = const [],
    this.rsiPeriods = const [],
    this.maVolPeriods = const [],
    this.bollPeriods = const {},
    this.macdPeriods = const {},
    this.mainHeight = kDefaultChartHeight,
    this.scrollToRight,
    this.controller,
    this.onEventTap,
    this.isLandscape = false,
    this.enableDrag = true,
    this.enableScale = true,
    this.loading = false,
    this.isInTrade = true,
    this.interval,
    this.keepZoom = false,
    this.isAutoScale = false,
    this.windowInfoBuilder,
    this.onPointerChanged,
    this.withBlinkAnimation = false,
    this.onPortfolioLogTap,
    this.onSymbolLogTap,
    this.imageCache,
    this.onRecoTap,
    this.masterMap = const {},
    this.recomByTime = const {},
    this.syncMultiCharts = false,
  });

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
