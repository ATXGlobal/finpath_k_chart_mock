import 'package:finpath_mobile/mixins/index.dart';
import 'package:finpath_mobile/models/enums/chart_timeframe.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'grid.freezed.dart';
part 'grid.g.dart';

@freezed
@JsonSerializable(explicitToJson: true)
class ChartGridModel with _$ChartGridModel {
  @JsonKey(name: 'dx', readValue: convertJsonValueToDouble)
  final double dx;

  @JsonKey(name: 'time', readValue: convertJsonValueToInt)
  final int time;

  @JsonKey(name: 'index', readValue: convertJsonValueToInt)
  final int index;

  @JsonKey(
    name: 'interval',
    defaultValue: ChartTimeframe.day1,
    readValue: _intervalFromJson,
  )
  final ChartTimeframe interval;

  const ChartGridModel({
    required this.dx,
    required this.time,
    required this.index,
    required this.interval,
  });

  Map<String, Object?> toJson() => _$ChartGridModelToJson(this);

  factory ChartGridModel.fromJson(Map<String, Object?> json) {
    return _$ChartGridModelFromJson(json);
  }

  DateTime get dateTime => DateTime.fromMillisecondsSinceEpoch(time);
}

ChartTimeframe? _intervalFromJson(Map<dynamic, dynamic> json, String key) {
  final value = json[key];
  return ChartTimeframe.fromValue2(value?.toString() ?? '');
}
