import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/common/forms/app_form_reader.dart';
import 'package:synclinkiotapp_flutter/common/nav/goto_page.dart';
import 'package:synclinkiotapp_flutter/common/utils/snackbar_utils.dart';
import 'package:synclinkiotapp_flutter/features/rule/rule_provider.dart';
import 'package:synclinkiotapp_flutter/features/rule/task/constants.dart';
import 'package:synclinkiotapp_flutter/main.dart';


Future<void> onSaveFromRuleTask(
  BuildContext context, 
  WidgetRef ref, 
  OperationMode operationMode, 
  AutomationRule? rule
) async {
  final form = AppFormReader(ref);
  try {
    final displayName = form.text(RuleTaskEditKey.displayName, defaultValue: '未命名');
    final isEnabled = form.boolean(RuleTaskEditKey.enabled, defaultValue: true);
    final selectedActuators = form.multiSelect<SensorTriggerOption>(RuleTaskEditKey.actuatorOptions);
    final ramps = form.integer(RuleTaskEditKey.ramps, defaultValue: 10);
    final duration = form.integer(RuleTaskEditKey.duration, defaultValue: 20);

    if (selectedActuators.isEmpty) {
      showError(context, '請選擇至少一個執行設備');
      return;
    }

    final finalId =
        (operationMode == OperationMode.uiEdit && rule != null) ? rule.id : null;

    final newRule = AutomationRule(
      id: finalId,
      displayName: displayName,
      enabled: isEnabled,
      tag: RuleType.manualTask, // ⚠️ 假設你的 Tag 叫 manual
      manualTask: RuleManualTaskModel(
        relayOptions: selectedActuators,
        ramps: ramps,
        duration: duration,
      ), 
      authUserId: client.auth.authInfo!.authUserId,
    );

    if (operationMode == OperationMode.uiEdit) {
      await client.rule.updateRule(newRule);
    } else {
      await client.rule.createRule(newRule);
    }
    ref.invalidate(ruleListProvider);

    form.clearKeys(RuleTaskEditKey.allKeys);
    showSuccess(context, '儲存成功');
    AppNav.pop(context);
  } catch (e) {
    showError(context, '儲存失敗: $e');
  }
}