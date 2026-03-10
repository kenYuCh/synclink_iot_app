import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/common/forms/app_form_reader.dart';
import 'package:synclinkiotapp_flutter/common/nav/goto_page.dart';
import 'package:synclinkiotapp_flutter/components/app_edit_list_tile.dart';
import 'package:synclinkiotapp_flutter/components/app_mutiple_select_tile.dart';
import 'package:synclinkiotapp_flutter/components/app_switch_list_tile.dart';
import 'package:synclinkiotapp_flutter/features/rule/rule_provider.dart';
import 'package:synclinkiotapp_flutter/features/rule/timer/constants.dart';
import 'package:synclinkiotapp_flutter/features/rule/timer/timer_save.dart';

// 假設你的路徑
// import 'rule_timer_keys.dart';
// import 'automation_rule_model.dart';

class RuleTimerPage extends ConsumerStatefulWidget {
  final AutomationRule? rule;
  final OperationMode operationMode;
  const RuleTimerPage({
    super.key,
    this.rule,
    required this.operationMode,
  });

  @override
  ConsumerState<RuleTimerPage> createState() => _RuleTimerPageState();
}

class _RuleTimerPageState extends ConsumerState<RuleTimerPage> {
  @override
  void initState() {
    super.initState();
    // 💡 初始化：只在頁面建立時執行一次
    _initializeData();
  }

  void _initializeData() {
    // 判斷是否為編輯模式且有資料
    if (widget.operationMode == OperationMode.uiEdit && widget.rule != null) {
      final model = widget.rule!.timer;
      final app = AppFormReader(ref);

      Future.microtask(() {
        if (model != null) {
          // 填充基礎欄位
          app.updateText(RuleTimerEditKey.displayName, widget.rule!.displayName);
          app.updateBoolean(RuleTimerEditKey.enabled, widget.rule!.enabled);

          // 填充 Timer 專屬欄位
          app.updateMultiSelect<SensorTriggerOption>(
            RuleTimerEditKey.actuatorOptions, 
            model.relayOptions
          );
          app.updateText(RuleTimerEditKey.startTime, model.startTime ?? '00:00');
          app.updateText(RuleTimerEditKey.stopTime, model.stopTime ?? '23:59');
          app.updateText(RuleTimerEditKey.duration, model.duration?.toString() ?? '0');
          app.updateText(RuleTimerEditKey.interval, model.interval?.toString() ?? '0');
          app.updateText(RuleTimerEditKey.frequency, model.frequency?.toString() ?? '0');
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // 1. 監聽所需的資料流
    final relayOptionsAsync = ref.watch(filteredDeviceOptionsProvider(DeviceFeatureType.actuator)).value;
    
    // 2. 獲取編輯模式下的數據模型供 UI 使用 (若需要 initialValue)
    final editModel = widget.operationMode == OperationMode.uiEdit ? widget.rule?.timer : null;

    

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.operationMode == OperationMode.uiEdit ? 'Edit Timer' : 'New Timer'),
        leading: IconButton(
          onPressed: () {
            // 返回前清理表單，避免下次進來（例如新增模式）時看到殘留資料
            AppFormReader(ref).clearKeys(RuleTimerEditKey.allKeys);
            AppNav.pop(context);
          }, 
          icon: const Icon(Icons.arrow_back_rounded)
        ),
        actions: [
          IconButton(
            onPressed: () async => await onSaveFromRuleTimer(context, ref, widget.operationMode, widget.rule),
            icon: const Icon(Icons.save_rounded),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          // Display Name
          AppEditListTile(
            title: 'Display Name',
            fieldKey: RuleTimerEditKey.displayName,
            fieldInputType: FieldInputType.text,
            icon: Icons.text_fields_rounded,
            initialValue: widget.rule?.displayName ?? 'New Timer Task',
          ),
          
          const Divider(height: 1),
          
          // Actuator Options
          AppMultiSelectionTile<SensorTriggerOption>(
            title: "Actuator Options",
            fieldKey: RuleTimerEditKey.actuatorOptions,
            options: relayOptionsAsync ?? [],
            labelMapper: (actuator) => "${actuator.displayName} - ${actuator.featureLabel}",
            itemKey: (actuator) => actuator.serial + actuator.featureName,
            // 編輯模式優先用原本的，新增模式可預設取第一個或不選
            initialValue: editModel?.relayOptions ?? (widget.operationMode == OperationMode.uiCreate ? relayOptionsAsync?.take(1).toList() : null),
          ),

          const Divider(height: 1),

          // Time Range Row
          Row(
            children: [
              Expanded(
                child: AppEditListTile(
                  title: 'Start Time',
                  fieldKey: RuleTimerEditKey.startTime,
                  fieldInputType: FieldInputType.time,
                  initialValue: editModel?.startTime ?? '00:00',
                  icon: Icons.access_time_rounded,
                ),
              ),
              Expanded(
                child: AppEditListTile(
                  title: 'Stop Time',
                  fieldKey: RuleTimerEditKey.stopTime,
                  fieldInputType: FieldInputType.time,
                  initialValue: editModel?.stopTime ?? '23:59',
                  icon: Icons.access_time_rounded,
                ),
              ),
            ],
          ),

          const Divider(height: 1),

          // // Duration
          Row(children: [
            Expanded(child: AppEditListTile(
              title: 'Duration (sec)',
              fieldKey: RuleTimerEditKey.duration,
              fieldInputType: FieldInputType.int,
              initialValue: editModel?.duration?.toString() ?? '0',
              icon: Icons.timer_outlined,
              min: 0,
              max: 65535,
            ),),
            Expanded(child: AppEditListTile(
              title: 'Interval (sec)',
              fieldKey: RuleTimerEditKey.interval,
              fieldInputType: FieldInputType.int,
              initialValue: editModel?.interval?.toString() ?? '0',
              icon: Icons.timer_outlined,
              min: 0,
              max: 65535,
            ))],
          ),

          const Divider(height: 1),

          AppEditListTile(
            title: 'Frequency (sec)',
            fieldKey: RuleTimerEditKey.frequency,
            fieldInputType: FieldInputType.int,
            initialValue: editModel?.frequency?.toString() ?? '0',
            icon: Icons.timer_outlined,
            min: 0,
            max: 65535,
          ),

          const Divider(height: 1),

          // Enabled Switch
          AppSwitchListTile(
            title: 'Enabled', 
            subtitle: 'Enable this timer rule', 
            icon: Icons.toggle_on_rounded, 
            fieldKey: RuleTimerEditKey.enabled,
            
            initialValue: widget.rule?.enabled ?? true,
            onAfterChanged: (value) {
              debugPrint('Timer Task Enabled: $value');
            },
          ),
        ],
      ),
    );
  }
}