// Activity：Rule 測量點觸發通知與 Rule 操作訊息
import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/main.dart';

/// Rule 活動項目
class RuleActivityItem {
  RuleActivityItem({
    required this.type,
    required this.ts,
    this.sn,
    this.payloadJson,
  });

  final String type; // rule_trigger | rule_op
  final String ts;
  final String? sn;
  final String? payloadJson;
}

/// Activity 串流：訂閱 watchMyStream，收集 rule_trigger / rule_op
class ActivityStreamNotifier extends StateNotifier<List<RuleActivityItem>> {
  ActivityStreamNotifier() : super([]) {
    _subscribe();
  }

  StreamSubscription<dynamic>? _subscription;

  void _subscribe() {
    _subscription?.cancel();
    debugPrint('[ActivityStream] 開始訂閱...');
    _subscription = client.streamRoom.watchMyStream().listen(
      (event) {
        if (event is! UserStreamEvent) return;
        final type = event.type;
        if (type == 'rule_trigger' || type == 'rule_op') {
          state = [
            RuleActivityItem(
              type: type,
              ts: event.ts ?? DateTime.now().toIso8601String(),
              sn: event.sn,
              payloadJson: event.payloadJson,
            ),
            ...state,
          ];
          state = state.take(100).toList();
        }
      },
      onError: (e, st) => debugPrint('[ActivityStream] error: $e'),
      onDone: () {
        debugPrint('[ActivityStream] 關閉，2 秒後重連');
        Future.delayed(const Duration(seconds: 2), _subscribe);
      },
    );
  }

  void dispose() {
    _subscription?.cancel();
  }
}

final activityStreamProvider =
    StateNotifierProvider.autoDispose<ActivityStreamNotifier, List<RuleActivityItem>>(
  (ref) => ActivityStreamNotifier(),
);
