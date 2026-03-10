import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/common/forms/app_form_reader.dart';
import 'package:synclinkiotapp_flutter/components/app_switch_list_tile.dart';
import 'package:synclinkiotapp_flutter/features/rule/rule_provider.dart';
import 'package:synclinkiotapp_flutter/common/nav/goto_page.dart';
import 'package:synclinkiotapp_flutter/components/app_edit_list_tile.dart';
import 'package:synclinkiotapp_flutter/components/app_mutiple_select_tile.dart';
import 'package:synclinkiotapp_flutter/features/rule/task/constants.dart';
import 'package:synclinkiotapp_flutter/features/rule/task/task_save.dart';


class RuleTaskPage extends ConsumerStatefulWidget {
  final AutomationRule? rule;
  final OperationMode operationMode;

  const RuleTaskPage({
    super.key,
    this.rule,
    required this.operationMode,
  });

  @override
  ConsumerState<RuleTaskPage> createState() => _RuleTaskPageState();
}

class _RuleTaskPageState extends ConsumerState<RuleTaskPage> {
  @override
  void initState() {
    super.initState();
    // 💡 頁面初始化：僅在進入時執行一次填充
    _initializeData();
  }

  void _initializeData() {
    if (widget.operationMode == OperationMode.uiEdit && widget.rule != null) {
      final model = widget.rule!.manualTask; // 假設 model 內叫 task
      final app = AppFormReader(ref);

      Future.microtask(() {
        if (model != null) {
          app.updateText(RuleTaskEditKey.displayName, widget.rule!.displayName);
          app.updateBoolean(RuleTaskEditKey.enabled, widget.rule!.enabled);
          
          app.updateMultiSelect<SensorTriggerOption>(
            RuleTaskEditKey.actuatorOptions, 
            model.relayOptions
          );
          app.updateText(RuleTaskEditKey.ramps, model.ramps?.toString() ?? '10');
          app.updateText(RuleTaskEditKey.duration, model.duration?.toString() ?? '20');
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final relayOptionsAsync = ref.watch(filteredDeviceOptionsProvider(DeviceFeatureType.actuator)).value;
    final editModel = widget.operationMode == OperationMode.uiEdit ? widget.rule?.manualTask : null;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.operationMode == OperationMode.uiEdit ? 'Edit Manual Task' : 'New Manual Task'),
        leading: IconButton(
          onPressed: () {
            // 返回前清理狀態，避免污染
            AppFormReader(ref).clearKeys(RuleTaskEditKey.allKeys);
            AppNav.pop(context);
          }, 
          icon: const Icon(Icons.arrow_back_rounded)
        ),
        actions: [
          IconButton(
            onPressed: () async => await onSaveFromRuleTask(
              context, 
              ref, 
              widget.operationMode, 
              widget.rule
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
            fieldKey: RuleTaskEditKey.displayName,
            fieldInputType: FieldInputType.text,
            icon: Icons.text_fields_rounded,
            initialValue: widget.rule?.displayName ?? 'New Task',
          ),
          
          const Divider(height: 1),
          
          // Actuator Options
          AppMultiSelectionTile<SensorTriggerOption>(
            title: "Actuator Options",
            fieldKey: RuleTaskEditKey.actuatorOptions,
            options: relayOptionsAsync ?? [],
            labelMapper: (actuator) => "${actuator.displayName} - ${actuator.featureLabel}",
            itemKey: (actuator) => actuator.serial + actuator.featureName,
            initialValue: editModel?.relayOptions,
          ),

          const Divider(height: 1),

          // Ramps
          AppEditListTile(
            title: 'Ramps (sec)',
            fieldKey: RuleTaskEditKey.ramps,
            fieldInputType: FieldInputType.int,
            initialValue: editModel?.ramps?.toString() ?? '0',
            min: 0,
            max: 65535,
            icon: Icons.trending_up_rounded,
          ),

          // Durations
          AppEditListTile(
            title: 'Durations (sec)',
            fieldKey: RuleTaskEditKey.duration,
            fieldInputType: FieldInputType.int,
            initialValue: editModel?.duration?.toString() ?? '0',
            min: 0,
            max: 65535,
            icon: Icons.timer_outlined,
          ),

          const Divider(height: 1),

          // Enabled
          AppSwitchListTile(
            title: 'Enabled', 
            subtitle: 'Enable this manual task', 
            icon: Icons.toggle_on_rounded, 
            fieldKey: RuleTaskEditKey.enabled,
            initialValue: widget.rule?.enabled ?? true,
          ),
        ],
      ),
    );
  }
}
