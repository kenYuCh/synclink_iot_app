import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/common/forms/app_form_reader.dart';
import 'package:synclinkiotapp_flutter/components/app_switch_list_tile.dart';
import 'package:synclinkiotapp_flutter/features/rule/rule_extension.dart';
import 'package:synclinkiotapp_flutter/features/rule/rule_provider.dart';
import 'package:synclinkiotapp_flutter/common/nav/goto_page.dart';
import 'package:synclinkiotapp_flutter/components/app_edit_list_tile.dart';
import 'package:synclinkiotapp_flutter/components/app_list_tile.dart';
import 'package:synclinkiotapp_flutter/components/app_mutiple_select_tile.dart';
import 'package:synclinkiotapp_flutter/components/app_schedule_select_tile.dart';
import 'package:synclinkiotapp_flutter/features/rule/schedule/constants.dart';
import 'package:synclinkiotapp_flutter/features/rule/schedule/schedule_save.dart';

class RuleSchedulePage extends ConsumerStatefulWidget {
  final AutomationRule? rule;
  final OperationMode operationMode;

  const RuleSchedulePage({
    super.key,
    this.rule,
    required this.operationMode,
  });

  @override
  ConsumerState<RuleSchedulePage> createState() => _RuleSchedulePageState();
}

class _RuleSchedulePageState extends ConsumerState<RuleSchedulePage> {
  @override
  void initState() {
    super.initState();
    // 💡 初始化：只在頁面建立時填充一次 Provider
    _initializeData();
  }

  void _initializeData() {
    if (widget.operationMode == OperationMode.uiEdit && widget.rule != null) {
      final model = widget.rule!.schedule;
      final app = AppFormReader(ref);

      Future.microtask(() {
        if (model != null) {
          // 填充名稱與啟用狀態
          app.updateText(RuleScheduleEditKey.displayName, widget.rule!.displayName);
          app.updateBoolean(RuleScheduleEditKey.enabled, widget.rule!.enabled);

          // 填充排程專屬資料
          app.updateMultiSelect<SensorTriggerOption>(
            RuleScheduleEditKey.actuatorOptions,
            model.relayOptions,
          );
          // 注意：確保你的 Model 欄位名稱是 weekendOptions
          app.updateMultiSelect<ScheduleTimer>(
            RuleScheduleEditKey.weekendOptions,
            model.weekendOptions,
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // 監聽所需的異步資料
    final relayOptionsAsync = ref.watch(filteredDeviceOptionsProvider(DeviceFeatureType.actuator)).value;
    final scheduleTimerOptionsAsync = ref.watch(scheduleTimerOptionsProvider).value;

    final editModel = widget.operationMode == OperationMode.uiEdit ? widget.rule?.schedule : null;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.operationMode == OperationMode.uiEdit ? 'Edit Schedule' : 'New Schedule'),
        leading: IconButton(
          onPressed: () {
            // 返回前清理狀態
            AppFormReader(ref).clearKeys(RuleScheduleEditKey.allKeys);
            AppNav.pop(context);
          },
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        actions: [
    
          IconButton(
            onPressed: () async => await onSaveFromRuleSchedule(
              context,
              ref,
              widget.operationMode,
              widget.rule,
            ),
            icon: const Icon(Icons.save_rounded),
          ),
        ],
      ),
      body: ListView(
        children: [
          // Display Name
          AppEditListTile(
            title: 'Display Name',
            fieldKey: RuleScheduleEditKey.displayName,
            fieldInputType: FieldInputType.text,
            icon: Icons.text_fields_rounded,
            initialValue: widget.rule?.displayName ?? 'New Schedule Rule',
          ),
          
          const Divider(height: 1),

          // Actuator Options (設備多選)
          AppMultiSelectionTile<SensorTriggerOption>(
            title: "Actuator Options",
            fieldKey: RuleScheduleEditKey.actuatorOptions,
            options: relayOptionsAsync ?? [],
            labelMapper: (actuator) => "${actuator.displayName} - ${actuator.featureLabel}",
            itemKey: (actuator) => actuator.uniqueId,
            // 編輯模式優先用原本的，新增模式則不預設
            initialValue: editModel?.relayOptions,
          ),

          const Divider(height: 1),

          // Schedule Timer Options (星期與時間設定)
          AppScheduleTimerSelectionTile<ScheduleTimer>(
            title: "Schedule Timer Options",
            fieldKey: RuleScheduleEditKey.weekendOptions,
            options: scheduleTimerOptionsAsync ?? [],
            labelMapper: (scheduleTimer) => scheduleTimer.weekend?.label ?? '',
            itemKey: (scheduleTimer) => scheduleTimer.weekend?.op.name ?? '',
            initialValue: editModel?.weekendOptions,
          ),

          const Divider(height: 1),

          // Enabled Switch
          AppSwitchListTile(
            title: 'Enabled',
            subtitle: 'Enable this schedule task',
            icon: Icons.toggle_on_rounded,
            fieldKey: RuleScheduleEditKey.enabled,
            initialValue: widget.rule?.enabled ?? true,
          ),
        ],
      ),
    );
  }
}
