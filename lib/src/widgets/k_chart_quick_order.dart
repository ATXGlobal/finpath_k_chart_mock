import 'package:flutter/material.dart';

import 'package:finpath_mobile/finpath_mobile_library.dart';

import 'package:finpath_k_chart/finpath_k_chart.dart';

class ChartQuickOrder extends StatelessWidget {
  final ChartConfig chartConfig;
  final ChartColors chartColors;
  final ChartPainter chartPainter;
  final bool isTestnet;
  final bool isNewbie;
  final Offset? selectedPoint;
  final KLineEntity? lastKline;
  final Function()? onOrderSuccess;

  const ChartQuickOrder({
    super.key,
    required this.chartConfig,
    required this.chartColors,
    required this.chartPainter,
    this.isTestnet = false,
    this.isNewbie = false,
    this.selectedPoint,
    this.lastKline,
    this.onOrderSuccess,
  });

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
