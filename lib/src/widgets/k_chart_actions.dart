import 'package:flutter/material.dart';

import 'package:finpath_mobile/finpath_mobile_library.dart';

import 'package:finpath_k_chart/finpath_k_chart.dart';

class KChartScrollRight extends StatelessWidget {
  final ChartPainter chartPainter;
  final ChartConfig chartConfig;
  final double mainWidth;
  final int dataCount;
  final Function() onTap;

  const KChartScrollRight({
    super.key,
    required this.chartPainter,
    required this.chartConfig,
    required this.mainWidth,
    required this.dataCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class KChartAutoScaleButton extends StatelessWidget {
  final ChartConfig chartConfig;
  final double mainWidth;
  final double mainHeight;
  final Function() onTap;

  const KChartAutoScaleButton({
    super.key,
    required this.chartConfig,
    required this.mainWidth,
    required this.mainHeight,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
