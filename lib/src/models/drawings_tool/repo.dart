import 'package:flutter/material.dart';

import 'index.dart';

class DrawingsToolRepo extends ChangeNotifier {
  Future<bool> saveDrawings() async {
    return false;
  }

  final List<DrawingsBaseModel> _drawings = [];

  List<DrawingsBaseModel> get drawings => [];

  List get allTrendLines => [];

  DrawingsBaseModel? getShapeById(String id) {
    return null;
  }

  List<DrawingsBaseModel> getDrawingsBySymbol(dynamic symbol) {
    return [];
  }

  DrawingsBaseModel? _selectedShape;

  DrawingsBaseModel? get selectedShape => _selectedShape;

  void selectShape(DrawingsBaseModel? shape, {bool notify = true}) {}

  void addShape(DrawingsBaseModel shape, {bool notify = true}) {}

  void removeShapeById(String id, {bool notify = true}) {}

  void removeSelectedShape({bool notify = true}) {}

  void updateShapeConfigById(
    String id, {
    String? colorHex,
    int? index,
    double? strokeWidth,
    String? style,
    bool? locked,
    bool? show,
    bool notify = true,
  }) {}

  void updateSelectedShapeConfig({
    String? colorHex,
    int? index,
    double? strokeWidth,
    String? style,
    bool? locked,
    bool? show,
    bool notify = true,
  }) {}

  void removeAllDrawings({bool notify = true, dynamic symbol}) {}

  final DrawingConfigModel _config = DrawingConfigModel();

  DrawingConfigModel get config => DrawingConfigModel();

  void updateConfig({
    String? type,
    String? chartTag,
    bool? visible,
    bool? continuousDrawing,
    bool? toolBarVisible,
    bool notify = true,
  }) {}
}
