import 'package:flutter/material.dart';

import 'package:finpath_mobile/finpath_mobile_library.dart';

class DepthChart extends StatelessWidget {
  final List<DepthEntity> bids;
  final List<DepthEntity> asks;
  final int fixedLength;
  final Color? buyPathColor;
  final Color? sellPathColor;
  final ChartColors chartColors;

  const DepthChart(
    this.bids,
    this.asks,
    this.chartColors, {
    super.key,
    this.fixedLength = 2,
    this.buyPathColor,
    this.sellPathColor,
  });

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class DepthChartPainter extends CustomPainter {
  final List<DepthEntity>? mBuyData;
  final List<DepthEntity>? mSellData;
  final Offset? pressOffset;
  final bool isLongPress;
  final int? fixedLength;
  final Color? mBuyPathColor;
  final Color? mSellPathColor;
  final ChartColors chartColors;

  DepthChartPainter(
    this.mBuyData,
    this.mSellData,
    this.pressOffset,
    this.isLongPress,
    this.fixedLength,
    this.mBuyPathColor,
    this.mSellPathColor,
    this.chartColors,
  );

  @override
  void paint(Canvas canvas, Size size) {}

  @override
  bool shouldRepaint(DepthChartPainter oldDelegate) {
    return true;
  }
}
