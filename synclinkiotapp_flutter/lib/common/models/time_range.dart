import 'package:flutter/material.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';

enum TimeRange {
  hour1("1小時前"),
  hour24("24小時"),
  day3("3天"),
  day7("7天"),
  month1("1個月"),
  month3("3個月"),
  month6("6個月"),
  year1("1年"),
  custom("自選時段");

  final String label;
  const TimeRange(this.label);
}

class DataPoint {
  final int? index;
  final DateTime? dateTime;
  final DeviceFeatureName feature;
  final dynamic value;
  DataPoint(this.index, this.dateTime, this.feature, this.value);
}



// 定義一個參數模型，方便傳遞給 Provider
@immutable
class MetricParams {
  final String sn;
  final String startStr;
  final String endStr;

  const MetricParams({
    required this.sn,
    required this.startStr,
    required this.endStr,
  });

  // 🎯 這是解決「瘋狂讀取」的核心：讓 Riverpod 知道內容一樣就不要重跑
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MetricParams &&
          runtimeType == other.runtimeType &&
          sn == other.sn &&
          startStr == other.startStr &&
          endStr == other.endStr;

  @override
  int get hashCode => sn.hashCode ^ startStr.hashCode ^ endStr.hashCode;
}
