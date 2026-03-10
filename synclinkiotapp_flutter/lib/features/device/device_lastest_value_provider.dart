// 1. 定義狀態儲存槽
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/features/device/device_service.dart';


class ActivePointNotifier extends StateNotifier<Map<String, ActiveServicePoint>> {
  final Ref ref; // 注入 Ref 以便未來可能的連動
  ActivePointNotifier(this.ref) : super({}) {
    init();
  }
  Future<void> init() async {
    try {
       final deviceAPI = ref.read(deviceServiceProvider);
      final points = await deviceAPI.getMyServicePointsWithTelemetry();
      updatePoints(points);
    } catch (e) {
      print("初始化 ActivePoint 失敗: $e");
    }
  }

  void updatePoints(List<ActiveServicePoint> points) {
    final Map<String, ActiveServicePoint> newMap = {};
    for (var p in points) {
      newMap["${p.deviceId}_${p.featureId}"] = p;
    }
    state = newMap;
  }
}


String formatTimeAgo(String? isoString) {
  if (isoString == null || isoString.isEmpty) return '--';

  try {
    // 解析 ISO 8601 字串 (例如 2026-02-24T13:13:39.048065)
    final DateTime dateTime = DateTime.parse(isoString).toLocal();
    final DateTime now = DateTime.now();
    final Duration difference = now.difference(dateTime);

    if (difference.inSeconds < 60) {
      return '${difference.inSeconds} secs ago';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} min ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hours ago';
    } else if (difference.inDays < 7) {
      // 1 到 6 天顯示 X days
      return '${difference.inDays} days';
    } else {
      // 超過一週顯示實際日期
      return '${dateTime.year}/${dateTime.month}/${dateTime.day}';
    }
  } catch (e) {
    return '--';
  }
}

// 建立 Provider 時傳入 ref
final activePointProvider = StateNotifierProvider<ActivePointNotifier, Map<String, ActiveServicePoint>>((ref) {
  return ActivePointNotifier(ref);
});