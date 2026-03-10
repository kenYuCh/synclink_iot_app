import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/common/forms/app_form_reader.dart';
import 'package:synclinkiotapp_flutter/common/nav/goto_page.dart';
import 'package:synclinkiotapp_flutter/common/utils/snackbar_utils.dart';
import 'package:synclinkiotapp_flutter/features/rule/irrigation/constants.dart';
import 'package:synclinkiotapp_flutter/features/rule/rule_provider.dart';
import 'package:synclinkiotapp_flutter/main.dart';

Future<void> onSaveFromRuleIrrigation(
  BuildContext context,
  WidgetRef ref,
  OperationMode operationMode,
  AutomationRule? rule,
) async {
  final form = AppFormReader(ref);
  try {
    final displayName =
        form.text(RuleIrrigationEditKey.displayName, defaultValue: '未命名');
    final isEnabled =
        form.boolean(RuleIrrigationEditKey.enabled, defaultValue: true);
    final selectedActuators = form
        .multiSelect<SensorTriggerOption>(RuleIrrigationEditKey.actuatorOptions);
    final selectedWeekends =
        form.multiSelect<ScheduleTimer>(RuleIrrigationEditKey.weekendOptions);

    if (selectedActuators.isEmpty || selectedWeekends.isEmpty) {
      showError(context, '請填寫完整設備與排程時間');
      return;
    }

    final finalId = (operationMode == OperationMode.uiEdit && rule != null)
        ? rule.id
        : null;

    final newRule = AutomationRule(
      id: finalId,
      authUserId: client.auth.authInfo!.authUserId,
      displayName: displayName,
      enabled: isEnabled,
      tag: RuleType.schedule,
      schedule: RuleScheduleModel(
        relayOptions: selectedActuators,
        weekendOptions: selectedWeekends,
      ),
    );

    if (operationMode == OperationMode.uiEdit) {
      await client.rule.updateRule(newRule);
    } else {
      await client.rule.createRule(newRule);
    }
    ref.invalidate(ruleListProvider);

    form.clearKeys(RuleIrrigationEditKey.allKeys);
    showSuccess(context, '儲存成功');
    AppNav.pop(context);
  } catch (e) {
    showError(context, '儲存失敗: $e');
  }
}
