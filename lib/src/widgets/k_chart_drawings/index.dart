import 'package:flutter/material.dart';

import 'package:finpath_mobile/finpath_mobile_library.dart';

import 'package:finpath_k_chart/finpath_k_chart.dart';

class ChartDrawings extends StatelessWidget {
  final ChartConfig chartConfig;
  final ChartColors chartColors;
  final ChartPainter chartPainter;
  final IChartableSymbol symbol;
  final Offset? selectedPoint;
  final bool isOnTap;
  final double totalWidth;

  const ChartDrawings({
    super.key,
    required this.chartConfig,
    required this.chartColors,
    required this.chartPainter,
    required this.symbol,
    this.selectedPoint,
    this.isOnTap = false,
    required this.totalWidth,
  });

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class DrawingsToolPopup extends StatelessWidget {
  final IChartableSymbol symbol;
  final String chartTag;

  const DrawingsToolPopup({
    super.key,
    required this.symbol,
    required this.chartTag,
  });

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class ActionButton extends StatelessWidget {
  final String text;
  final TextStyle? textStyle;
  final String icon;
  final AppIconOptions? iconOptions;
  final VoidCallback? onTap;
  final bool isExpanded;
  final double? width;
  final double height;

  const ActionButton({
    super.key,
    required this.text,
    required this.icon,
    required this.onTap,
    this.textStyle,
    this.iconOptions,
    this.isExpanded = false,
    this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class ChartDrawingAllTools extends StatelessWidget {
  final IChartableSymbol symbol;
  final String chartTag;
  final bool isHorizontal;

  const ChartDrawingAllTools({
    super.key,
    required this.symbol,
    required this.chartTag,
    this.isHorizontal = false,
  });

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

mixin DrawingsToolMixin {
  Future<bool> handleRemoveAllDrawings({
    required IChartableSymbol symbol,
    required BuildContext context,
  }) async {
    return false;
  }
}

class DrawingToolBarToggler extends StatelessWidget {
  final IChartableSymbol symbol;
  final String tag;

  const DrawingToolBarToggler({
    super.key,
    required this.symbol,
    required this.tag,
  });

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class DrawingExpandPortraitIconButton extends StatelessWidget {
  final IChartableSymbol symbol;

  const DrawingExpandPortraitIconButton({super.key, required this.symbol});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

mixin DrawingsToolStateMixin<T extends StatefulWidget> on State<T> {
  @protected
  void onContinuousDrawingChanged(bool toggle) {}

  @protected
  void onDrawingTypeChanged(DrawingType? type) {}

  @protected
  void onDrawingTypePicked(DrawingType? type) {}

  @protected
  void onDrawingVisibleChanged(bool visible) {}
}
