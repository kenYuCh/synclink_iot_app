import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:synclinkiotapp_flutter/common/providers/app_data_provider.dart';
import 'package:synclinkiotapp_flutter/components/app_switch_list_tile.dart';
import 'package:synclinkiotapp_flutter/features/rule/rule_provider.dart';
import 'package:synclinkiotapp_flutter/components/app_list_tile.dart';

class AppFormReader {
  final WidgetRef ref;
  AppFormReader(this.ref);

  /// 抓取字串，若為空則回傳 defaultValue
  String text(String key, {String defaultValue = ''}) {
    return ref.read(appEditListTileProvider(key))?.toString() ?? defaultValue;
  }

  void updateText(String key, String value) {
    ref.read(appEditListTileProvider(key).notifier).state = value;
  }

  void updateSingleSelect<T>(String key, T? value) {
    ref.read(appEditListTileProvider(key).notifier).state = value;
  }

  void updateMultiSelect<T>(String key, List<T>? values) {
    if (values == null) return;
    // 必須轉成 Set 才能存入 appMultiSelectionProvider
    ref.read(appMultiSelectionProvider(key).notifier).state = values.toSet();
  }

  /// 抓取整數
  int integer(String key, {int defaultValue = 0}) {
    final val = ref.read(appEditListTileProvider(key));
    if (val == null) return defaultValue;
    return int.tryParse(val.toString()) ?? defaultValue;
  }

  double? decimal(String key) {
    final val = ref.read(appEditListTileProvider(key));
    if (val == null || val.toString().isEmpty) return null;
    return double.tryParse(val.toString());
  }

  /// 抓取開關狀態
  bool boolean(String key, {bool defaultValue = true}) {
    final val = ref.read(appEditListTileProvider(key));
    if (val == null) return defaultValue;
    return val as bool;
  }

  void updateBoolean(String key, bool value) {
    ref.read(appEditListTileProvider(key).notifier).state = value;
  }

  /// 抓取多選清單 (自動處理 Set -> List)
  List<T> multiSelect<T>(String key) {
    final selection = ref.read(appMultiSelectionProvider(key));
    if (selection is Set) return selection.cast<T>().toList();
    return [];
  }
  /// 抓取單選項目並自動轉型 (增加泛型支援)
  T? singleSelect<T>(String key) {
    final val = ref.read(appEditListTileProvider(key));
    return val is T ? val : null;
  }



  //將 "HH:mm" 格式轉為總分鐘數，方便比較
  int _timeToMinutes(String timeStr) {
    try {
      final parts = timeStr.split(':');
      if (parts.length != 2) return 0;
      final hours = int.parse(parts[0]);
      final minutes = int.parse(parts[1]);
      return (hours * 60) + minutes;
    } catch (e) {
      return 0;
    }
  }

  /// 驗證時間範圍：前者 (start) 不可大於後者 (stop)
  /// 回傳 null 代表驗證通過，回傳 String 代表錯誤訊息
  String? validateTimeRange(String startKey, String stopKey, {String? customError}) {
    final startStr = text(startKey, defaultValue: '00:00');
    final stopStr = text(stopKey, defaultValue: '23:59');

    final startMinutes = _timeToMinutes(startStr);
    final stopMinutes = _timeToMinutes(stopStr);

    if (startMinutes > stopMinutes) {
      return customError ?? '開始時間 ($startStr) 不可晚於結束時間 ($stopStr)';
    }
    return null; // 驗證成功
  }

  // void clearAllStates(WidgetRef ref, List<StateProviderFamily<Object?, String>> providers) {
  //   for (final provider in providers) {
  //     ref.invalidate(provider);
  //   }
  // }
  static final _targetFamilies = [
    appEditListTileProvider,
    // appListTileSwitchProvider,
    appMultiSelectionProvider,
  ];
  void clearKeys(List<String> keys) {
    for (final key in keys) {
      for (final family in _targetFamilies) {
        ref.invalidate(family(key));
      }
    }
  }
}
