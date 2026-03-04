import 'package:flutter/material.dart';

import 'package:finpath_mobile/finpath_mobile_library.dart';

class KChartWidgetCompact2 extends StatelessWidget {
  final List<KLineEntity>? datas;
  final String? locale;
  final int fixedLength;
  final ChartColors chartColors;
  final ChartConfig chartConfig;
  final double mainHeight;

  const KChartWidgetCompact2({
    super.key,
    required this.datas,
    required this.chartConfig,
    required this.chartColors,
    this.fixedLength = 2,
    this.mainHeight = 40,
    this.locale,
  });

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
