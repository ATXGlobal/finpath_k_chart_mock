import 'package:flutter/material.dart';

import 'package:finpath_mobile/finpath_mobile_library.dart';

class KChartYAxis extends StatelessWidget {
  final double mainWidth;
  final double mainHeight;
  final ChartConfig chartConfig;
  final double width;
  final Function(DragUpdateDetails) onDragUpdate;
  final Function()? onDoubleTap;
  final Function()? onTap;

  const KChartYAxis({
    super.key,
    required this.mainWidth,
    required this.mainHeight,
    required this.chartConfig,
    required this.width,
    required this.onDragUpdate,
    this.onDoubleTap,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
