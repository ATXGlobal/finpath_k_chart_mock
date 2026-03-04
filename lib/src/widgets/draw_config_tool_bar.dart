import 'package:flutter/material.dart';

class DrawConfigToolBar extends StatelessWidget {
  static const double height = 34;

  final double parentWidth;
  final double parentHeight;

  const DrawConfigToolBar({
    super.key,
    required this.parentWidth,
    required this.parentHeight,
  });

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class ToolBarContent extends StatelessWidget {
  final Color? color;
  final double? strokeWidth;
  final double parentWidth;
  final double parentHeight;
  final ValueChanged<Color>? onColorChange;
  final ValueChanged<double>? onWidthChange;
  final VoidCallback? onRemove;

  const ToolBarContent({
    super.key,
    this.color,
    this.strokeWidth,
    required this.parentWidth,
    required this.parentHeight,
    this.onColorChange,
    this.onWidthChange,
    this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class SelectButton extends StatelessWidget {
  final String? image;
  final Widget? customImage;
  final Color? color;
  final VoidCallback? onPress;

  const SelectButton({
    super.key,
    this.image,
    this.customImage,
    this.color,
    this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class SelectColor extends StatelessWidget {
  final Color? selectedColor;
  final ValueChanged<Color>? onValueChange;

  const SelectColor({super.key, this.selectedColor, this.onValueChange});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class SelectWidth extends StatelessWidget {
  final double? selectedWidth;
  final ValueChanged<double>? onValueChange;

  const SelectWidth({super.key, this.selectedWidth, this.onValueChange});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class WidthPalette extends StatelessWidget {
  final double selectedWidth;
  final ValueChanged<double>? onValueChange;

  const WidthPalette({
    super.key,
    required this.selectedWidth,
    this.onValueChange,
  });

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class ColorPalette extends StatelessWidget {
  final Color color;
  final ValueChanged<Color>? onValueChange;

  const ColorPalette({super.key, required this.color, this.onValueChange});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
