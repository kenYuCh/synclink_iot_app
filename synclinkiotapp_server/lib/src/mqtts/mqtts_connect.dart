
import 'dart:io';
import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';

// 請勿更動。
class MqttsConnectionServiceTest {
  MqttServerClient? _client;

  Future<void> initialize() async {

    final host = Platform.environment['MQTT_BROKER_HOST'] ?? 'localhost';
    final port = int.tryParse(Platform.environment['MQTT_BROKER_PORT'] ?? '8884') ?? 8884;
    final username = Platform.environment['MQTT_GM_USER'] ?? 'gm';
    final password = Platform.environment['MQTT_GM_PASSWORD'] ?? 'GM_Mqtt_Pass123';
    // 是否使用 mTLS (false)
    final useMtls = Platform.environment['MQTT_USE_MTLS'] == 'true';
    final clientId = "serverpod_gm_${DateTime.now().millisecondsSinceEpoch}";
  
    _client = MqttServerClient("127.0.0.1", clientId);
    _client!.logging(on: false); // 調試時開啟
    _client!.secure = true;     // 8884/8883 都是安全埠
    _client!.setProtocolV311();
    _client!.keepAlivePeriod = 20;
    _client!.connectTimeoutPeriod = 5;
    _client!.resubscribeOnAutoReconnect = true;
    _client!.autoReconnect = true;
    _client!.port = port;
    _client!.server = host;
    _client!.onDisconnected = () => onDisconnected();
    _client!.onConnected = () => onConnected();
    _client!.onAutoReconnect = () => onAutoReconnect();
    _client!.onAutoReconnected = () => onAutoReconnected();
    // _client!.onFailedConnectionAttempt = (int value) => onFailedConnectionAttempt(value);
    _client!.onSubscribed = (String topic) => onSubscribed(topic);
    _client!.onUnsubscribed = (String? topic) => onUnsubscribed(topic);
    final SecurityContext context = SecurityContext.defaultContext;

    // 2. 處理 SSL/TLS 邏輯
    print('跳過驗證');
    _client!.onBadCertificate = (dynamic certificate){
      print("certificate: $certificate");
      return true;
    };

    _client!.securityContext = context;

    try {
      print('MQTT 連線資訊: $host:$port, 使用者: $username, 密碼: $password, mTLS: $useMtls');
      await _client!.connect(username, password);
      if (_client!.connectionStatus?.state == MqttConnectionState.connected) {
      }
    } catch (e) {
      _client!.disconnect();
    }
  }

  void onConnected(){
    print("✅ MQTT 連線成功");
    _client!.updates!.listen(onUpdates); // 監聽 MQTT 消息(必須是連線成功後在監聽)
    subscribeTopic('devices/+/telemetry', MqttQos.atLeastOnce);    
  }


  void onDisconnected(){
    print("❌ MQTT 斷線了");
  }

  void onAutoReconnect(){
    print("✅ MQTT 正在自動重連...");
  }

  void onAutoReconnected(){
    print("✅ MQTT 自動重連成功");
  }

  void onFailedConnectionAttempt(int value){
    print("❌ MQTT 連線失敗: $value");
  }

  void onSubscribed(String topic){
    print("✅ MQTT 訂閱成功: $topic");
  }

  void onUnsubscribed(String? topic){
    print("✅ MQTT 取消訂閱成功: $topic");
  }

  void onUpdates(List<MqttReceivedMessage<MqttMessage?>> messages) {
    for (var m in messages) {
      final payload = m.payload as MqttPublishMessage;
      final pt = MqttPublishPayload.bytesToStringAsString(payload.payload.message);
      print('【收到通知】主題: <${m.topic}>, 內容: $pt');
    }
  }

  void publishMessage(String topic, String message, MqttQos qos){
    _client!.publishMessage(topic, qos, MqttClientPayloadBuilder().addString(message).payload!);
  }

  void subscribeTopic(String topic, MqttQos qos){
    _client!.subscribe(topic, qos);
  }
}






