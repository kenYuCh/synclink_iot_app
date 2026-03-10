import 'dart:convert';

import 'package:dartantic_ai/dartantic_ai.dart';
import 'package:serverpod/serverpod.dart';
import 'package:synclinkiotapp_server/src/auth/authenticated_endpoint.dart';
import 'package:synclinkiotapp_server/src/future_calls/helper_call.dart';
import 'package:synclinkiotapp_server/src/generated/protocol.dart';
import 'package:synclinkiotapp_server/src/mqtts/mqtts_telemetry_bridge.dart';

class GeminiAiService {
  //
  static Future<GeminiAiModel> generateContent(
    Session session,
    String ingredients,
    
  ) async {
    final geminiApiKey = session.passwords['geminiApiKey'];
    if (geminiApiKey == null) throw Exception('Gemini API key not found');

    // 定義一個讓 AI 可以呼叫的工具
    final timeTool = Tool(
      name: 'get_current_time',
      description: '獲取當前的精確日期與時間',
      onCall: (_) async => {'now': DateTime.now().toIso8601String()},
    );

    // ---------------------- 1. 定義讀取 IoT 數據的工具
    final iotTool = Tool(
      name: 'get_sensor_data',
      description: '從物聯網系統讀取即時數值',
      inputSchema: Schema.fromMap({
        'type': 'object',
        'properties': {
          'sn': {
            'type': 'string',
            'description': '設備的序列號，例如 device_001',
          },
        },
        'required': ['sn'],
      }),
      onCall: (args) async {
        final mapArgs = args as Map<String, dynamic>;
        final String sn = mapArgs['sn'];

        final data = await ActiveServicePoint.db.find(
          session,
          where: (t) {
            return t.device.sn.equals(sn);
          },
          include: ActiveServicePoint.include(
            feature: DeviceFeatureName.include(),
          ),
        );

        if (data.isEmpty) {
          return {'error': '找不到序列號為 $sn 的設備數據'};
        }

        Map<String, String> resJson = {};
        for (var t in data) {
          final featureName = t.feature?.name ?? 'unknown';
          final featureValue = t.lastValue;
          resJson[featureName] = featureValue.toString();
        }
        // 建議加上時間與 SN 回饋，讓 AI 回答更精準
        resJson['queried_sn'] = sn;
        resJson['current_time'] = DateTime.now().toIso8601String();

        return resJson;
      },
    );
    // ---------------------- Controller MQTT Auto
    final controlTool = Tool(
      name: 'control_device',
      description: '控制致動器設備的開關狀態',
      inputSchema: Schema.fromMap({
        'type': 'object',
        'properties': {
          'sn': {'type': 'string'},
          'action': {
            'type': 'string',
            'enum': ['ON', 'OFF'],
          },
          'feature': {'type': 'string', 'description': '要控制的功能，如 fan, light'},
        },
        'required': ['sn', 'action', 'feature'],
      }),
      // ...
      onCall: (args) async {
        final params = args as Map<String, dynamic>;
        // final stateKey = CacheKeys.state(1, 'ai_$params["sn"]_$params["feature"]');
        // final holder = await session.caches.global.get<StringHolder>(stateKey);
        // await session.caches.global.put(stateKey, StringHolder(value: ""));
        // ...
        // 這裡實作你的控制邏輯，例如發送 MQTT 指令
        TelemetryIngestBridge.instance?.publishOp(
          session.currentAuthUserId!,
          jsonEncode({
            "type": "op",
            "sn": params['sn'].toString(),
            "target": params['feature'].toString(),
            "payload": {
              "ref_action": params['action'].toString()
            }
          }),
        );
        return {
          'status': 'success',
          'message':
              '已將 ${params['sn']} 的 ${params['feature']} 切換為 ${params['action']}',
        };
      },
    );
    

    final agent = Agent.forProvider(
      // enableThinking: true,
      GoogleProvider(apiKey: geminiApiKey),
      // chatModelName: 'gemini-2.5-flash',
      // chatModelOptions: GoogleChatModelOptions(),
      enableThinking: true,
      tools: [timeTool, iotTool, controlTool],
    );

    final response = await agent.send(
      ingredients,
      history: [
        ChatMessage.system("你是一個物聯網助手。如果用戶沒提供 SN，請先詢問他要查詢哪台設備。"),
        ChatMessage.system("現在的精確時間是：${DateTime.now()}。請以此為準回答。"),
      ],
    ); // asked

    return GeminiAiModel(
      author: 'Gemini',
      authUserId: session.currentAuthUserId!,
      text: response.output,
      date: DateTime.now(),
      ingredients: ingredients,
    );
  }
}
