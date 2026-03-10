import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/common/forms/app_form_reader.dart';
import 'package:synclinkiotapp_flutter/common/nav/goto_page.dart';
import 'package:synclinkiotapp_flutter/common/utils/snackbar_utils.dart';
import 'package:synclinkiotapp_flutter/features/rule/rule_provider.dart';
import 'package:synclinkiotapp_flutter/features/rule/sensor_trigger/constants.dart';
import 'package:synclinkiotapp_flutter/main.dart';



Future<void> onSaveFromRuleSensorTrigger(BuildContext context, WidgetRef ref, OperationMode operationMode, AutomationRule? rule) async {
  // rule?.toJson();
  // print('onSaveFromRuleSensorTrigger rule: ${rule?.toJson()}');
  
  final form = AppFormReader(ref);
  try {
    // --- 1. 取得基本資訊 ---
    final displayName = form.text(SensorTriggerEditKey.displayName, defaultValue: rule?.displayName ?? '未命名');
    final isEnabled = form.boolean(SensorTriggerEditKey.enabled, defaultValue: rule?.enabled ?? false);
    // --- 2. 處理核心選擇項 (必填驗證) ---
    final sensor = form.singleSelect<SensorTriggerOption>(SensorTriggerEditKey.sensorOptions);
    final aboveOp = form.singleSelect<ThresholdOperatorOption>(SensorTriggerEditKey.aboveRole);
    final underOp = form.singleSelect<ThresholdOperatorOption>(SensorTriggerEditKey.underRole);

    if (sensor == null || aboveOp == null || underOp == null) {
      showError(context, '請填寫完整資訊 (Sensor 與 Role 為必填)');
      return;
    }
    
    // --- 3. 處理數值解析 Helper (改為回傳 double?) ---
    final aboveThreshold = form.decimal(SensorTriggerEditKey.aboveThreshold);
    final aboveThresholdMin = form.decimal(SensorTriggerEditKey.aboveThresholdBetweenMin);
    final aboveThresholdMax = form.decimal(SensorTriggerEditKey.aboveThresholdBetweenMax);
    final underThreshold = form.decimal(SensorTriggerEditKey.underThreshold);
    final underThresholdMin = form.decimal(SensorTriggerEditKey.underThresholdBetweenMin);
    final underThresholdMax = form.decimal(SensorTriggerEditKey.underThresholdBetweenMax);
    // --- 4. 判斷是否為 Between 模式並準備數據 ---
    final isAboveBetween = aboveOp.op == ThresholdOperator.between;
    final isUnderBetween = underOp.op == ThresholdOperator.between;

    // --- 5. 處理多選列表 (Actuators) ---
    final aboveRelayOptions = form.multiSelect<SensorTriggerOption>(SensorTriggerEditKey.aboveRelayOptions);
    final underRelayOptions = form.multiSelect<SensorTriggerOption>(SensorTriggerEditKey.underRelayOptions);
    // .....
    // --- 6. 建構最終模型 (根據 Serverpod 欄位對應) ---
    final sensorTriggerModel = RuleSensorTriggerModel(
      // id: operationMode == OperationMode.uiEdit ? rule!.sensorTrigger!.id : null,
      sensorOptions: sensor,
      // Above 部分
      aboveOp: aboveOp,
      aboveThreshold: isAboveBetween ? null : aboveThreshold,
      aboveThresholdMin: isAboveBetween ? aboveThresholdMin : null,
      aboveThresholdMax: isAboveBetween ? aboveThresholdMax : null,
      aboveRelayOptions: aboveRelayOptions,

      // Under 部分
      underOp: underOp,
      underThreshold: isUnderBetween ? null : underThreshold,
      underThresholdMin: isUnderBetween ? underThresholdMin : null,
      underThresholdMax: isUnderBetween ? underThresholdMax : null,
      underRelayOptions: underRelayOptions,

      
    
    );

    final newRule = AutomationRule(
      id: operationMode == OperationMode.uiEdit ? rule!.id : null,
      displayName: displayName,
      enabled: isEnabled,
      tag: RuleType.sensorTrigger,
      sensorTrigger: sensorTriggerModel,
      authUserId: client.auth.authInfo!.authUserId,
    );
    // --- 7. 儲存至 Server ---
    if (operationMode == OperationMode.uiEdit) {
      print('!!!!!!!!!!! Update Rule: ${newRule.toJson()}');
      await client.rule.updateRule(newRule);
    } else {
      print('!!!!!!!!!!! Create Rule: ${newRule.toJson()}');
      await client.rule.createRule(newRule);
    }
    ref.invalidate(ruleListProvider);
    // --- 8. 清理狀態 ---
    form.clearKeys(SensorTriggerEditKey.allKeys);
    // --- 9. 關閉頁面 ---
    AppNav.pop(context);
    showSuccess(context, '儲存成功');
  } catch (e) {
    showError(context, '儲存失敗: $e');
    print('Save error details: $e');
  }
}
