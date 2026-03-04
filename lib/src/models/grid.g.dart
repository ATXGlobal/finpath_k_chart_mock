// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grid.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChartGridModel _$ChartGridModelFromJson(Map<String, dynamic> json) =>
    ChartGridModel(
      dx: (convertJsonValueToDouble(json, 'dx') as num).toDouble(),
      time: (convertJsonValueToInt(json, 'time') as num).toInt(),
      index: (convertJsonValueToInt(json, 'index') as num).toInt(),
      interval:
          $enumDecodeNullable(
            _$ChartTimeframeEnumMap,
            _intervalFromJson(json, 'interval'),
          ) ??
          ChartTimeframe.day1,
    );

Map<String, dynamic> _$ChartGridModelToJson(ChartGridModel instance) =>
    <String, dynamic>{
      'dx': instance.dx,
      'time': instance.time,
      'index': instance.index,
      'interval': _$ChartTimeframeEnumMap[instance.interval]!,
    };

const _$ChartTimeframeEnumMap = {
  ChartTimeframe.minutes1: 'minutes1',
  ChartTimeframe.minutes5: 'minutes5',
  ChartTimeframe.minutes15: 'minutes15',
  ChartTimeframe.minutes30: 'minutes30',
  ChartTimeframe.hour1: 'hour1',
  ChartTimeframe.hour4: 'hour4',
  ChartTimeframe.day1: 'day1',
  ChartTimeframe.week1: 'week1',
  ChartTimeframe.month1: 'month1',
};
