// Telemetry 更新廣播：MQTT persist 後通知 Flutter client 即時刷新
import 'dart:async';

final _controller = StreamController<void>.broadcast();

/// 收到 telemetry 並寫入 DB 後呼叫
void notifyTelemetryUpdated() {
  if (!_controller.isClosed) {
    _controller.add(null);
  }
}

/// 供 watchTelemetry 訂閱
Stream<void> get telemetryUpdateStream => _controller.stream;
