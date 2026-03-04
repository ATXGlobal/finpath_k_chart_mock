import 'dart:math';

import 'package:flutter/material.dart';

import 'package:collection/collection.dart';

import 'shape_style.dart';

enum DrawingType {
  TrendLineSegment,
  // TrendLineSegment,
  // TrendLineRay,
  TrendLineArrow,

  // Horizontal lines
  H_Segment,
  H_Line,
  H_Price,

  // Vertical lines
  // VSegment,
  // VLine,
  // VRay,

  // Shape
  // Circle,
  Geometric_Triangle,
  Geometric_Rectangle,

  // Fibonacci
  Fibonacci,

  // More tools...
  Measure;

  static DrawingType? fromName(String? name) {
    return DrawingType.values.firstWhereOrNull((e) => e.name == name);
  }

  bool get isTrendLine {
    List<DrawingType> types = [TrendLineSegment, TrendLineArrow];
    return types.contains(this);
  }

  bool get isHozLine {
    List<DrawingType> types = [H_Segment, H_Line, H_Price];

    return types.contains(this);
  }

  bool get isGeometricShape {
    List<DrawingType> types = [Geometric_Rectangle, Geometric_Triangle];
    return types.contains(this);
  }

  bool get isTrendLineArrow => this == TrendLineArrow;
  bool get isRect => this == Geometric_Rectangle;
  bool get isTriangle => this == Geometric_Triangle;
  bool get isFibo => this == Fibonacci;
  bool get isMeasure => this == Measure;

  bool get onlyNeedP1 {
    List<DrawingType> types = [H_Line, H_Price];
    return types.contains(this);
  }

  String getLabel(BuildContext context) {
    return 'Unknown';
  }

  String get image {
    return '';
  }
}

class DrawingsBaseModel {
  final String id;
  final String symbol;
  final String? tradingType;
  final String drawingType;
  ShapeConfigModel config;
  Path? tapArea;
  bool isSelected;

  DrawingsBaseModel({
    required this.id,
    required this.symbol,
    this.tradingType = 'default',
    required this.drawingType,
    required this.config,
    this.tapArea,
    this.isSelected = false,
  });

  // fromJson
  factory DrawingsBaseModel.fromJson(Map<String, dynamic> json) {
    return DrawingsBaseModel(
      id: json['id'],
      drawingType: json['drawingType'],
      symbol: json['symbol'],
      tradingType: json['tradingType'],
      config: ShapeConfigModel.fromJson(json['config']),
      isSelected: json['isSelected'] == true,
    );
  }

  // toJson
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'drawingType': drawingType,
      'symbol': symbol,
      'tradingType': tradingType,
      'config': config.toJson(),
      'isSelected': isSelected,
    };
  }

  bool contains(Offset pointer) {
    return tapArea?.contains(pointer) == true;
  }

  DrawingType? get drawingTypeEnum => DrawingType.fromName(drawingType);
}

class DrawingConfigModel {
  String type;
  String chartTag;
  bool visible;
  bool continuousDrawing;
  bool toolBarVisible;

  DrawingConfigModel({
    this.type = 'unknown',
    this.chartTag = '',
    this.visible = true,
    this.continuousDrawing = false,
    this.toolBarVisible = false,
  });

  // fromJson
  factory DrawingConfigModel.fromJson(Map<String, dynamic> json) {
    return DrawingConfigModel(
      type: json['type'],
      chartTag: json['chartTag'],
      visible: json['visible'] == true,
      continuousDrawing: json['continuousDrawing'] == true,
      toolBarVisible: json['toolBarVisible'] == true,
    );
  }

  // toJson
  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'chartTag': chartTag,
      'visible': visible,
      'continuousDrawing': continuousDrawing,
      'toolBarVisible': toolBarVisible,
    };
  }

  DrawingType? get drawingType => DrawingType.fromName(type);
}

class DrawingObjectModel {
  String? type;
  Offset? draft;
  Offset? p1;
  Offset? p2;
  Offset? p3;

  DrawingObjectModel({this.type, this.draft, this.p1, this.p2, this.p3});

  // toJson
  Map<String, dynamic> toJson() {
    return {'type': type, 'draft': draft, 'p1': p1, 'p2': p2, 'p3': p3};
  }

  bool get canCreateShape {
    if (drawingType == null) {
      return false;
    }

    if (drawingType!.onlyNeedP1) {
      return p1 != null;
    }

    if (drawingType!.isTriangle) {
      return p1 != null && p2 != null && p3 != null;
    }

    return p1 != null && p2 != null;
  }

  bool get p1Created => p1 != null;

  bool get p2Created => p2 != null;

  void update(
    Offset offset, {
    double? limitLeft,
    double? limitRight,
    double? limitTop,
    double? limitBottom,
  }) {
    if (draft != null) {
      if (p1Created && drawingType?.isHozLine == true) {
        // If hoz line, only update dx, hold dy
        draft = Offset(draft!.dx + offset.dx, draft!.dy);
      } else {
        draft = draft! + offset;
      }
      _logMsg("_debug draft updated: $draft");

      // Alway clamp dx to 0 - mWidth
      if (limitLeft != null) {
        draft = Offset(max(limitLeft, draft!.dx), draft!.dy);
      }

      if (limitRight != null) {
        draft = Offset(min(limitRight, draft!.dx), draft!.dy);
      }

      if (limitTop != null) {
        draft = Offset(draft!.dx, max(limitTop, draft!.dy));
      }

      if (limitBottom != null) {
        draft = Offset(draft!.dx, min(limitBottom, draft!.dy));
      }
    }
  }

  void _logMsg(String msg) {
    // print("[DrawingObjectModel] $msg");
  }

  void reset() {
    draft = null;
    p1 = null;
    p2 = null;
    p3 = null;
    type = null;
  }

  void createP1() {
    _logMsg("_debug p1 created");
    p1 = draft;
  }

  void createP2() {
    _logMsg("_debug p2 created");
    p2 = draft;
  }

  void createP3() {
    _logMsg("_debug p3 created");
    p3 = draft;
  }

  DrawingType? get drawingType => DrawingType.fromName(type);
}
