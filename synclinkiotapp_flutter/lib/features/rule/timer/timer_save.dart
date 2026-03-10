import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/common/forms/app_form_reader.dart';
import 'package:synclinkiotapp_flutter/common/nav/goto_page.dart';
import 'package:synclinkiotapp_flutter/common/utils/snackbar_utils.dart';
import 'package:synclinkiotapp_flutter/features/rule/rule_provider.dart';
import 'package:synclinkiotapp_flutter/features/rule/timer/constants.dart';
import 'package:synclinkiotapp_flutter/main.dart';

Future<void> onSaveFromRuleTimer(
  BuildContext context, 
  WidgetRef ref, 
  OperationMode operationMode, 
  AutomationRule? rule
) async {
  final form = AppFormReader(ref);
  try {
    // --- 1. 取得基本資訊 ---
    final displayName = form.text(RuleTimerEditKey.displayName, defaultValue: '未命名');
    final isEnabled = form.boolean(RuleTimerEditKey.enabled, defaultValue: true);
    
    // --- 2. 處理設備多選 ---
    final selectedActuators = form.multiSelect<SensorTriggerOption>(RuleTimerEditKey.actuatorOptions);
    
    // --- 3. 數值解析 ---
    final duration = form.integer(RuleTimerEditKey.duration, defaultValue: -1);
    final interval = form.integer(RuleTimerEditKey.interval, defaultValue: -1);
    final frequency = form.integer(RuleTimerEditKey.frequency, defaultValue: -1);
    final startTime = form.text(RuleTimerEditKey.startTime, defaultValue: '00:00');
    final stopTime = form.text(RuleTimerEditKey.stopTime, defaultValue: '23:59');

    // --- 4. 驗證 ---
    if (selectedActuators.isEmpty) {
      showError(context, '請至少選擇一個執行設備 (Actuator)');
      return;
    }

    // --- 5. 建立/更新模型 ---
    // 💡 邏輯：如果是編輯模式，沿用舊 ID；如果是新增模式，生成新 ID
    final finalId =
        (operationMode == OperationMode.uiEdit && rule != null) ? rule.id : null;

    final newRule = AutomationRule(
      id: finalId,
      displayName: displayName,
      enabled: isEnabled,
      tag: RuleType.timer, 
      timer: RuleTimerModel(
        relayOptions: selectedActuators, // ⚠️ 確保欄位名稱與你的 Model 定義一致
        startTime: startTime,
        stopTime: stopTime,
        duration: duration,
        interval: interval,
        frequency: frequency,
      ),
      authUserId: client.auth.authInfo!.authUserId,
    );

    // --- 6. 儲存至 Server ---
    if (operationMode == OperationMode.uiEdit) {
      await client.rule.updateRule(newRule);
    } else {
      await client.rule.createRule(newRule);
    }
    ref.invalidate(ruleListProvider);

    // --- 7. 清理狀態 (重要：避免下次進入頁面看到殘留) ---
    form.clearKeys(RuleTimerEditKey.allKeys);
    
    // 💡 如果你有用到特定 ID 的初始化鎖，也一併重置
    // ref.invalidate(timerPageInitProvider); 

    // --- 8. 成功提示與導回 ---
    showSuccess(context, '儲存成功');
    AppNav.pop(context);

  } catch (e) {
    showError(context, '儲存失敗: $e');
    print('❌ Save Error Details: $e');
  }
}