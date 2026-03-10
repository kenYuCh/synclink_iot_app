import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/common/models/time_range.dart';
import 'package:synclinkiotapp_flutter/common/providers/layout_provider.dart';
import 'package:synclinkiotapp_flutter/common/utils/snackbar_utils.dart';
import 'package:synclinkiotapp_flutter/features/dashboard/feature_edit_dialog.dart';
import 'package:synclinkiotapp_flutter/features/device/device_provider.dart';
import 'package:synclinkiotapp_flutter/main.dart';
import 'dart:math';

final List<Color> colorPalette = [
  Colors.redAccent,
  Colors.blueAccent,
  Colors.greenAccent,
  Colors.orangeAccent,
  Colors.purpleAccent,
];


Future<void> _openFeatureEdit(
    BuildContext context, WidgetRef ref, int featureId) async {
  try {
    final feature = await client.deviceFeatureName.getById(featureId);
    if (feature != null && context.mounted) {
      await showFeatureEditDialog(context, ref, feature);
      ref.invalidate(appDevicesProvider);
    } else if (context.mounted) {
      showError(context, '無法載入功能資料');
    }
  } catch (e) {
    if (context.mounted) showError(context, e.toString());
  }
}

class DataDetailPage extends ConsumerStatefulWidget {
  final Device? device;
  const DataDetailPage({
    super.key,
    required this.device,
  });

  @override
  ConsumerState<DataDetailPage> createState() => _DataDetailPageState();
}

class _DataDetailPageState extends ConsumerState<DataDetailPage> {

  // 🎯 Zoom & Pan 狀態
  double? minX;
  double? maxX;
  int lastDataLength = 0;
  
  @override
  Widget build(BuildContext context) {
    // ...
    final customRange = ref.watch(customDateRangeProvider);
    final selectedRange = ref.watch(selectedRangeProvider);
    final params = getSelectTimeRageParam(widget.device!.sn, customRange, selectedRange);
    final dataAsync = ref.watch(metricDataProvider(params));


    return Scaffold(
      appBar: AppBar(title: Text('${widget.device?.displayName} - 趨勢分析'), 
      leading: IconButton(onPressed:() {
        Navigator.pop(context);
      }, icon:Icon(Icons.arrow_back)),),
      // Data Point Array
      body: dataAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('載入失敗: $err')),
        data: (apiDataList) {
          if (apiDataList!.isEmpty) {
            return const Center(child: Text("暫無數據"));
          }

          // 🎯 當數據長度改變（切換時間範圍）時，重置縮放
          if (lastDataLength != apiDataList.length) {
            minX = 0;
            maxX = (apiDataList.length - 1).toDouble();
            lastDataLength = apiDataList.length;
          }

          // List<String> - e!.name / List<String?> e!.label
          final targetFeatures =
              widget.device!.features.map((e) => e!.name.toString()).toList();

          // return _buildMobileLayout(apiDataList, targetFeatures, selectedRange);
          return LayoutBuilder(
            builder: (context, constraints) {
              final double width = constraints.maxWidth;
              // 這裡會隨著你拉動網頁視窗「即時觸發」，不需要刷新頁面
              if (width > 900) {
                return _buildWebLayout(apiDataList, targetFeatures, selectedRange);
              } else {
                return _buildMobileLayout(apiDataList, targetFeatures, selectedRange);
              }
            },
          );

        },
      ),
    );
  }


  // ---------------------------- UI 組件
  Widget _buildTimeSelector(
      BuildContext context, WidgetRef ref, TimeRange selected) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SegmentedButton<TimeRange>(
        segments: TimeRange.values.map((range) {
          return ButtonSegment<TimeRange>(
            value: range,
            label: Text(range.label, style: const TextStyle(fontSize: 11)),
            icon: range == TimeRange.custom
                ? const Icon(Icons.edit_calendar, size: 12)
                : null,
          );
        }).toList(),
        selected: {selected},
        showSelectedIcon: false, // 關閉勾選圖示以節省寬度
        style: SegmentedButton.styleFrom(
          visualDensity: VisualDensity.compact,
          padding: EdgeInsets.zero,
        ),
        onSelectionChanged: (Set<TimeRange> newSelection) async {
          final range = newSelection.first;
          if (range == TimeRange.custom) {
            final picked = await showDateRangePicker(
              context: context,
              firstDate: DateTime(2025),
              lastDate: DateTime(2026, 12, 31),
            );
            if (picked != null) {
              ref.read(customDateRangeProvider.notifier).state = picked;
              ref.read(selectedRangeProvider.notifier).state = range;
            }
          } else {
            ref.read(selectedRangeProvider.notifier).state = range;
          }
        },
      ),
    );
  }

  // --- Chart Zoom 控制組件 ---
  Widget _buildZoomControls(double totalLength) {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.zoom_in, size: 16),
          onPressed: () {
            setState(() {
              double range = maxX! - minX!;
              if (range > 2) {
                // 限制最小縮放範圍
                double center = (minX! + maxX!) / 2;
                double newHalfRange = (range * 0.7) / 2;
                minX = center - newHalfRange;
                maxX = center + newHalfRange;
              }
            });
          },
        ),
        IconButton(
          icon: const Icon(Icons.zoom_out_map, size: 16),
          onPressed: () {
            setState(() {
              minX = 0;
              maxX = totalLength - 1;
            });
          },
        ),
        IconButton(
          icon: const Icon(Icons.arrow_back, size: 16),
          onPressed: () {
            setState(() {
              double range = maxX! - minX!;
              double step = range * 0.3;
              if (minX! - step >= 0) {
                minX = minX! - step;
                maxX = maxX! - step;
              } else {
                minX = 0;
                maxX = range;
              }
            });
          },
        ),
        IconButton(
          icon: const Icon(Icons.arrow_forward, size: 16),
          onPressed: () {
            setState(() {
              double range = maxX! - minX!;
              double step = range * 0.3;
              if (maxX! + step <= totalLength - 1) {
                minX = minX! + step;
                maxX = maxX! + step;
              } else {
                maxX = totalLength - 1;
                minX = maxX! - range;
              }
            });
          },
        ),
      ],
    );
  }

  // ---------------------------- Show Multiple Line Chart
  Widget _buildMultiLineChart(
      BuildContext context, 
      List<DataFeature> dataList, 
      List<String> targetFeatures
    ) {
    const double setupUp = 0.1;
    const double minY = -2;
    const double maxY = 5;
    // 數據歸一化
    Map<String, Map<String, double>> dynamicRanges = {};

    final apiDataList = dataList;

    for (var name in targetFeatures) {
      List<double> values = apiDataList.map((item) {
        final fValue = item.featureValue
            .firstWhere((e) => e?.name == name, orElse: () => null);
        return double.tryParse(fValue?.value.toString() ?? '0') ?? 0.0;
      }).toList();
      if (values.isNotEmpty) {
        double maxV = values.reduce(max);
        double minV = values.reduce(min);
        // 則手動給予一個微小區間，防止 (max - min) 為零導致崩潰
        if (maxV == minV) {
          maxV += setupUp;
          minV -= setupUp;
        } else {
          // 🎯 可選：給予 10% 的緩衝空間，讓線條不要頂到圖表最上方/最下方
          double padding = (maxV - minV) * setupUp;
          maxV += padding;
          minV -= padding;
        }
        dynamicRanges[name] = {'min': minV, 'max': maxV};
      }
    }

    // Get LineBarData
    List<LineChartBarData> getLineBarData(List<String> targetFeatures) {
      return targetFeatures.asMap().entries.map((featureEntry) {
        int index = featureEntry.key;
        String featureName = featureEntry.value;
        final range = dynamicRanges[featureName];
        if (range == null) return LineChartBarData(spots: []);
        return LineChartBarData(
          spots: apiDataList.asMap().entries.map((entry) {
            final fValue = entry.value.featureValue.firstWhere((e) => e?.name == featureName, orElse: () => null);
            double originalVal =
                double.tryParse(fValue?.value.toString() ?? '0') ?? 0.0;
            // 🎯 歸一化公式: (x - min) / (max - min)
            double normalizedVal = getNormalizedVal(originalVal, range['min']!, range['max']!); 
            return FlSpot(entry.key.toDouble(), normalizedVal);
          }).toList(),
          isCurved: true,
          curveSmoothness: 0.35,
          color: colorPalette[index % colorPalette.length],
          barWidth: 2, // 線粗
          dotData: const FlDotData(show: false),
        );
      }).toList();
    }


    // Get TouchToolTipData
    List<LineTooltipItem?> getTouchTooltipData(List<LineBarSpot> touchedSpots) {
      return touchedSpots.map((spot) {
        final index = spot.x.toInt();
        final featureName = targetFeatures[spot.barIndex];
        final range = dynamicRanges[featureName]!;
        double originalValue =
            (spot.y * (range['max']! - range['min']!)) +
                range['min']!;
        final timeStr = DateFormat('MM-dd HH:mm')
            .format(apiDataList[index].time);
        // .....
        return LineTooltipItem(
          spot.barIndex == 0 ? 'Time: $timeStr\n' : '',
          const TextStyle(color: Colors.white, fontSize: 10),
          children: [
            TextSpan(
              text:
                  '$featureName: ${originalValue.toStringAsFixed(1)}',
              style: TextStyle(
                  color: colorPalette[
                      spot.barIndex % colorPalette.length],
                  fontSize: 12),
            ),
          ],
        );
      }).toList();
    }
    
    return AspectRatio(
      aspectRatio: 1.2,
      child: Padding(
        padding: const EdgeInsets.only(right: 12.0),
        child: LineChart(
          LineChartData(
            clipData: const FlClipData.horizontal(), // 🎯 關鍵：裁切放大後的溢出線條
            minX: minX,
            maxX: maxX,
            minY: minY,
            maxY: maxY,
            //....
            lineTouchData: LineTouchData(
              handleBuiltInTouches: true,
              touchTooltipData: LineTouchTooltipData(
                getTooltipColor: (spot) => Colors.black87,
                showOnTopOfTheChartBoxArea: false,
                fitInsideHorizontally: true,
                fitInsideVertically: true,
                // tooltipHorizontalAlignment:FLHorizontalAlignment.left,
                getTooltipItems: (List<LineBarSpot> touchedSpots) {
                  return getTouchTooltipData(touchedSpots);
                },
              ),
            ),
            //....
            titlesData: FlTitlesData(
              leftTitles:
                  const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              rightTitles:
                  const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              topTitles:
                  const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  minIncluded: true,
                  maxIncluded: true,
                  showTitles: true,
                  // 🎯 動態間隔避免標籤重疊
                  interval: ((maxX! - minX!) / 8)
                      .clamp(-128, apiDataList.length.toDouble()),
                  getTitlesWidget: (val, meta) {
                    int i = val.toInt();
                    if (i >= 0 && i < apiDataList.length) {
                      return SideTitleWidget(
                        meta: meta,
                        space: 8,
                        child: Text(
                            DateFormat('MM-dd HH:mm').format(apiDataList[i].time),
                            style: const TextStyle(fontSize: 8)),
                      );
                    }
                    return const SizedBox();
                  },
                ),
              ),
            ),
            // backgroundColor: Colors.black,
            gridData: const FlGridData(drawHorizontalLine: true, drawVerticalLine: false),
            lineBarsData: getLineBarData(targetFeatures), // 
            borderData: FlBorderData( // 邊匡
                show: false,
                border: Border.symmetric(
                    vertical: BorderSide(width: 1, color: Colors.black))
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildChartWithDataCards(
      BuildContext context,
      List<DeviceFeatureName?> featureNames,
      List<DataFeature> apiDataList,
      List<String> targetFeatures) {
    final latestData = apiDataList.last;
    return Stack(
      children: [
        _buildMultiLineChart(context, apiDataList, targetFeatures),
        Positioned(
          top: 5,
          left: 5,
          child: Wrap(
            spacing: 6,
            runSpacing: 4,
            children: targetFeatures.asMap().entries.map((featureEntry) {
              int index = featureEntry.key;
              String featureName = featureEntry.value;
              final fValue = latestData.featureValue.firstWhere(
                  (e) => e?.name == featureName,
                  orElse: () => null);
              if (fValue == null) return const SizedBox();
              final currentColor = colorPalette[index % colorPalette.length];
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                decoration: BoxDecoration(
                  // ignore: deprecated_member_use
                  color: Colors.white.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(6),
                  // ignore: deprecated_member_use
                  border: Border.all(color: currentColor.withOpacity(0.4)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // ....
                    Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                            color: currentColor, shape: BoxShape.circle)),
                    const SizedBox(width: 4),
                    Text(featureName.replaceAll('air_', '').toUpperCase(),
                        style:
                            const TextStyle(fontSize: 8, color: Colors.grey)),
                    const SizedBox(width: 4),
                    Text(fValue.value.toString(),
                        style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: currentColor)),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }




  Widget _buildMobileLayout(List<DataFeature> apiDataList, List<String> targetFeatures, TimeRange selectedRange) {
    return PopScope(
      canPop: false, // 如果你想防止手勢滑動退出，可改為 false
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildTimeSelector(context, ref, selectedRange),
            // _buildTimeSelector(context, ref, selectedRange),
            const SizedBox(height: 10),
            // 🎯 縮放控制按鈕
            _buildZoomControls(apiDataList.length.toDouble()),
            const SizedBox(height: 10),
            _buildChartWithDataCards(context, widget.device!.features,
                apiDataList, targetFeatures),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // 💻 Desktop: 左右分割 (7:3)，左圖右表
  Widget _buildWebLayout(List<DataFeature> apiDataList, List<String> targetFeatures, TimeRange selectedRange) {
    return PopScope(
      canPop: false, // 如果你想防止手勢滑動退出，可改為 false
      child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          // mainAxisSize: MainAxisSize.max,
          children: [
            // _buildTimeSelector(context, ref, selectedRange),
            // // _buildTimeSelector(context, ref, selectedRange),
            // const SizedBox(height: 10),
            // // 🎯 縮放控制按鈕
            // _buildZoomControls(apiDataList.length.toDouble()),
            // const SizedBox(height: 10),
             _buildTimeSelector(context, ref, selectedRange),
            Expanded(
              flex: 1,
              child: _buildZoomControls(apiDataList.length.toDouble()),),
            Expanded(
              flex: 9,
              child: _buildChartWithDataCards(context, widget.device!.features,
                apiDataList, targetFeatures)),
          ],
        ),
      
    );
  }

  // List<DataFeature> _getSmoothedData(List<DataFeature> originalList, int groupSize) {
  //   if (originalList.length <= groupSize) return originalList;

  //   List<DataFeature> smoothedList = [];

  //   for (int i = 0; i < originalList.length; i += groupSize) {
  //     // 取得當前區間的子列表
  //     int end = (i + groupSize < originalList.length) ? i + groupSize : originalList.length;
  //     List<DataFeature> range = originalList.sublist(i, end);

  //     // 複製第一個元素作為基礎 (保留時間等資訊)
  //     var firstEntry = range.first;
      
  //     // 計算該區間內所有 Feature 的平均值
  //     List<FeatureValue?> averagedFeatures = [];
      
  //     // 假設 feature 結構一致，拿第一個點的 feature 列表來遍歷
  //     for (var f in firstEntry.featureValue) {
  //       if (f == null) continue;
        
  //       // 計算該 feature 在 range 內的總和
  //       double sum = 0;
  //       for (var item in range) {
  //         var targetF = item.featureValue.firstWhere((e) => e?.name == f.name, orElse: () => null);
  //         sum += double.tryParse(targetF?.value.toString() ?? '0') ?? 0.0;
  //       }
        
  //       // 產生平均後的數據點
  //       averagedFeatures.add(FeatureValue(
  //         name: f.name,
  //         value: (sum / range.length).toStringAsFixed(2),
  //       ));
  //     }

  //     smoothedList.add(DataFeature(
  //       time: firstEntry.time, // 使用區間開始的時間
  //       featureValue: averagedFeatures,
  //     ));
  //   }
  //   return smoothedList;
  // }
}


// 歸一化 ...
double getNormalizedVal(double originalVal, double rangeMin, double rangeMax) {
  double normalizedVal = (rangeMax - rangeMin) == 0
    ? 0
    : (originalVal - rangeMin) / (rangeMax - rangeMin);
  return normalizedVal;
  // return (originalVal - rangeMin) / (rangeMax - rangeMin);
}

// SeletTimeRageParam
MetricParams getSelectTimeRageParam(String deviceSn, DateTimeRange<DateTime>? customRange, TimeRange selectedRange) {
  final rawNow = DateTime.now();
  final stableNow = DateTime(
      rawNow.year, rawNow.month, rawNow.day, rawNow.hour, rawNow.minute);
  DateTime startTime;
  switch (selectedRange) {
    case TimeRange.hour1:
      startTime =  stableNow.subtract(const Duration(hours: 1));
    case TimeRange.hour24:
      startTime = stableNow.subtract(const Duration(days: 1));
      break;
    case TimeRange.day3:
      startTime = stableNow.subtract(const Duration(days: 3));
      break;
    case TimeRange.day7:
      startTime = stableNow.subtract(const Duration(days: 7));
      break;
    case TimeRange.month1:
      startTime = stableNow.subtract(const Duration(days: 30));
      break;
    case TimeRange.custom:
      startTime =
          customRange?.start ?? stableNow.subtract(const Duration(days: 1));
      break;
    default:
      startTime = stableNow.subtract(const Duration(days: 1));
  }
  final params = MetricParams(
    sn: deviceSn,
    startStr: startTime.toIso8601String(),
    endStr: (selectedRange == TimeRange.custom
            ? (customRange?.end ?? stableNow)
            : stableNow)
        .toIso8601String(),
  );
  return params;
}































  // // K線圖
  // Widget _buildCandlestickChart(
  //     BuildContext context, List<DataPoint> data, TimeRange range) {
  //   if (data.isEmpty)
  //     return const SizedBox(height: 250, child: Center(child: Text("暫無數據")));

  //   final List<Map<String, double>> ohlcData = _aggregateToOHLC(data, range);

  //   return SizedBox(
  //     height: 250,
  //     child: BarChart(
  //       BarChartData(
  //         alignment: BarChartAlignment.spaceAround,
  //         maxY: (ohlcData.map((e) => e['h']!).reduce(max) * 1.1),
  //         minY: (ohlcData.map((e) => e['l']!).reduce(min) * 0.9),
  //         barGroups: ohlcData.asMap().entries.map((e) {
  //           return _makeCandleGroup(e.key, e.value['o']!, e.value['h']!,
  //               e.value['l']!, e.value['c']!);
  //         }).toList(),
  //         titlesData: const FlTitlesData(
  //           topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
  //           rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
  //         ),
  //         borderData: FlBorderData(show: false),
  //       ),
  //     ),
  //   );
  // }

  // BarChartGroupData _makeCandleGroup(
  //     int x, double o, double h, double l, double c) {
  //   final bool isUp = c >= o;
  //   final color = isUp ? Colors.redAccent : Colors.greenAccent;
  //   return BarChartGroupData(
  //     x: x,
  //     barRods: [
  //       BarChartRodData(
  //           toY: h, fromY: l, color: color.withOpacity(0.4), width: 2),
  //       BarChartRodData(
  //           toY: c,
  //           fromY: o,
  //           color: color,
  //           width: 12,
  //           borderRadius: BorderRadius.circular(2)),
  //     ],
  //   );
  // }

  // // --- 聚合邏輯 ---
  // List<Map<String, double>> _aggregateToOHLC(
  //     List<DataPoint> data, TimeRange range) {
  //   // 根據數據量動態決定聚合大小 (目標顯示約 10-15 根 K 線)
  //   int groupSize = (data.length / 12).ceil();
  //   if (groupSize < 1) groupSize = 1;

  //   List<Map<String, double>> results = [];
  //   for (int i = 0; i < data.length; i += groupSize) {
  //     final chunk = data.sublist(
  //         i, i + groupSize > data.length ? data.length : i + groupSize);
  //     if (chunk.isEmpty) continue;

  //     final values =
  //         chunk.map((e) => double.tryParse(e.value.toString()) ?? 0.0).toList();
  //     results.add({
  //       'o': values.first,
  //       'c': values.last,
  //       'h': values.reduce(max),
  //       'l': values.reduce(min),
  //     });
  //   }
  //   return results;
  // }
