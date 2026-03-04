import 'package:flutter/material.dart';

import 'package:finpath_mobile/finpath_mobile_library.dart';

import 'package:finpath_k_chart/finpath_k_chart.dart';

class KChartWidgetCompact extends StatelessWidget {
  final KChartController? controller;
  final List<KLineEntity>? datas;
  final bool isLine;
  final bool hideGrid;
  final Map<String, ChartTranslations> translations;
  final String? locale;
  final ChartColors chartColors;
  final ChartConfig chartConfig;
  final VerticalTextAlignment verticalTextAlignment;
  final double xFrontPadding;
  final double mainHeight;
  final ChartTimeframe? timeframe;
  final bool isYtd;
  final bool loading;
  final List<int> maVolPeriods;

  const KChartWidgetCompact({
    super.key,
    required this.datas,
    required this.chartConfig,
    required this.chartColors,
    this.xFrontPadding = 50,
    this.isLine = false,
    this.hideGrid = true,
    this.translations = kChartTranslations,
    this.locale,
    this.verticalTextAlignment = VerticalTextAlignment.right,
    this.mainHeight = 300,
    this.controller,
    this.timeframe,
    this.isYtd = false,
    this.loading = false,
    this.maVolPeriods = const [],
  });

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
