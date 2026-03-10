// Client - Stream Controller：與 server watchMyStream 串接，接收即時 telemetry + heartbeat
import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/main.dart';

String? _getEventType(dynamic e) {
  if (e is UserStreamEvent) return e.type;
  if (e is Map) return e['type'] as String?;
  return null;
}

/// 即時 telemetry 快取：sn -> featureName -> value
class LiveTelemetryNotifier extends StateNotifier<Map<String, Map<String, String>>> {
  LiveTelemetryNotifier() : super({}) {
    _subscribe();
  }

  StreamSubscription<dynamic>? _subscription;
  bool _disposed = false;

  void _subscribe() {
    if (_disposed) return;
    _subscription?.cancel();
    debugPrint('[watchMyStream] 開始訂閱...');
    try {
      
      _subscription = client.streamRoom.watchMyStream().listen(
        (event) {
          debugPrint('[watchMyStream] 收到: $event');
          final type = _getEventType(event);
          if (type == null) {
            debugPrint('[watchMyStream] type 為空，略過');
            return;
          }
          switch (type) {
            case 'telemetry':
              _handleTelemetryEvent(event);
              break;
            case 'ping':
              debugPrint('[watchMyStream] heartbeat ping');
              break;
            case 'rule_trigger':
              _handleRuleEvent(event);
              break;
            case 'rule_op':
              _handleRuleEvent(event);
              break;
          }
        },
        onError: (e, st) {
          assert(() {
            debugPrint('watchMyStream error: $e\n$st');
            return true;
          }());
          if (!_disposed) _rescheduleSubscribe();
        },
        onDone: () {
          debugPrint('[watchMyStream] stream 關閉，2 秒後重連');
          if (!_disposed) _rescheduleSubscribe();
        },
        cancelOnError: false,
      );
    } catch (e, st) {
      assert(() {
        debugPrint('watchMyStream subscribe failed: $e\n$st');
        return true;
      }());
      if (!_disposed) _rescheduleSubscribe();
    }
  }

  void _handleRuleEvent(dynamic event) {
    String? sn;
    String? payloadJson;
    if (event is UserStreamEvent) {
      sn = event.sn;
      payloadJson = event.payloadJson;
    } else if (event is Map) {
      sn = event['sn'] as String?;
      payloadJson = event['payloadJson'] as String? ?? event['payload'] as String?;
    }
    if (sn != null || payloadJson != null) {
      debugPrint('[watchMyStream] rule event: type=${_getEventType(event)}, sn=$sn, payload=$payloadJson');
    }
  }

  void _handleTelemetryEvent(dynamic event) {
    String? sn;
    String? ts; // 1. 新增 ts 變數
    String? payloadJson;

    if (event is UserStreamEvent) {
      sn = event.sn;
      payloadJson = event.payloadJson;
      ts = event.ts.toString();
    } else if (event is Map) {
      sn = event['sn'] as String?;
      payloadJson = event['payloadJson'] as String? ?? event['payload'] as String?;
      ts = event['ts'] as String?;
    }
    if (sn != null && payloadJson != null && payloadJson.isNotEmpty) {
      try {
        final decoded = jsonDecode(payloadJson) as Map<String, dynamic>?;
        if (decoded != null) {
          final map = <String, String>{};
          for (final e in decoded.entries) {
            map[e.key] = e.value?.toString() ?? '';
          }

          if (ts != null) {
            map['ts'] = ts; 
          }

          state = {...state, sn: {...?state[sn], ...map}};
          debugPrint('[watchMyStream] telemetry 更新: sn=$sn, ts=$ts, payload=$map');
        }
      } catch (e) {
        debugPrint('[watchMyStream] jsonDecode 失敗: $e');
      }
    } else {
      debugPrint('[watchMyStream] telemetry 缺少 sn 或 payloadJson');
    }
  }

  void _rescheduleSubscribe() {
    if (_disposed) return;
    Future.delayed(const Duration(seconds: 2), () {
      if (!_disposed) _subscribe();
    });
  }

  void reset() {
    state = {};
  }

  @override
  void dispose() {
    _disposed = true;
    _subscription?.cancel();
    super.dispose();
  }
}

/// 即時 telemetry 狀態
final liveTelemetryProvider =
    StateNotifierProvider.autoDispose<LiveTelemetryNotifier, Map<String, Map<String, String>>>(
  (ref) => LiveTelemetryNotifier(),
);
