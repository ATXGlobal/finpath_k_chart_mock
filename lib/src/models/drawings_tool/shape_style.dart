import 'package:flutter/material.dart';

import 'package:finpath_mobile/finpath_mobile_library.dart';

enum LineStyleEnum {
  Solid,
  // Dashed,
  Dotted;

  static LineStyleEnum fromText(String text) {
    return LineStyleEnum.values.firstWhere(
      (e) => e.name == text,
      orElse: () => LineStyleEnum.Solid,
    );
  }
}

class ShapeConfigModel {
  /// Màu của line
  String colorHex;

  /// Độ ưu tiên của index
  int index;

  /// Độ dày của đường
  double strokeWidth;

  // Solid, Dashed, Dotted
  String style;

  /// Đường có bị khóa không
  bool locked;

  /// Đường có được hiển thị không
  bool show;

  ShapeConfigModel({
    required this.style,
    required this.colorHex,
    this.strokeWidth = 1.0,
    this.index = 0,
    this.locked = false,
    this.show = true,
  });

  // toJson
  Map<String, dynamic> toJson() {
    return {
      'colorHex': colorHex,
      'index': index,
      'strokeWidth': strokeWidth,
      'style': style,
      'locked': locked,
      'show': show,
    };
  }

  // fromJson
  factory ShapeConfigModel.fromJson(Map<String, dynamic> json) {
    return ShapeConfigModel(
      colorHex: json['colorHex'],
      index: json['index'],
      strokeWidth: json['strokeWidth'],
      style: json['style'],
      locked: json['locked'],
      show: json['show'],
    );
  }

  LineStyleEnum get styleEnum => LineStyleEnum.fromText(style);

  Color get color => HexColor.fromHex(colorHex);

  // default config
  static ShapeConfigModel get defaultConfig => ShapeConfigModel(
    colorHex: Colors.blue.toHex(),
    style: 'Solid',
    strokeWidth: 1.0,
    index: 0,
    locked: false,
    show: true,
  );

  // Example 1
  static Map<String, dynamic> get json_example_1 {
    return {
      // 'colorHex': '#000000',
      'colorHex': Colors.blue.toHex(),
      'style': 'Solid',
      'strokeWidth': 1.0,
      'index': 0,
      'locked': false,
      'show': true,
    };
  }

  static Map<String, dynamic> get json_example_2 {
    return {
      // 'colorHex': '#000000',
      'colorHex': Colors.red.toHex(),
      'style': 'Solid',
      'strokeWidth': 2.0,
      'index': 0,
      'locked': false,
      'show': true,
    };
  }

  static Map<String, dynamic> get json_example_3 {
    return {
      // 'colorHex': '#000000',
      'colorHex': Colors.green.toHex(),
      'style': 'Solid',
      'strokeWidth': 1.5,
      'index': 0,
      'locked': false,
      'show': true,
    };
  }
}
