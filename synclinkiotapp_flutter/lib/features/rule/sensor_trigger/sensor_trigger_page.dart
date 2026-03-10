import 'package:flutter/material.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/common/providers/app_data_provider.dart';
import 'package:synclinkiotapp_flutter/components/app_switch_list_tile.dart';
import 'package:synclinkiotapp_flutter/features/rule/rule_extension.dart';
import 'package:synclinkiotapp_flutter/features/rule/rule_provider.dart';
import 'package:synclinkiotapp_flutter/common/forms/app_form_reader.dart';
import 'package:synclinkiotapp_flutter/components/app_edit_list_tile.dart';
import 'package:synclinkiotapp_flutter/components/app_mutiple_select_tile.dart';
import 'package:synclinkiotapp_flutter/components/app_radio_select_title.dart';
import 'package:synclinkiotapp_flutter/common/nav/goto_page.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:synclinkiotapp_flutter/features/rule/sensor_trigger/constants.dart';
import 'package:synclinkiotapp_flutter/features/rule/sensor_trigger/sensor_trigger_save.dart';

class RuleSensorTriggerPage extends ConsumerStatefulWidget {
  final AutomationRule? rule;
  final OperationMode operationMode;

  const RuleSensorTriggerPage({
    super.key, 
    this.rule, 
    required this.operationMode
  });

  @override
  ConsumerState<RuleSensorTriggerPage> createState() => _RuleSensorTriggerPageState();
}

class _RuleSensorTriggerPageState extends ConsumerState<RuleSensorTriggerPage> {
  
  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _initializeData() {
    // 只有在編輯模式且 rule 不為空時才填充 Provider
    if (widget.operationMode == OperationMode.uiEdit && widget.rule != null) {
      final model = widget.rule!.sensorTrigger;
      final app = AppFormReader(ref);
      print('******** RuleSensorTriggerPage initState: ${widget.rule?.toJson()}');
      // 使用 Future.microtask 確保在 Widget Tree 建立完成後才改變 Provider 狀態
      Future.microtask(() {
        if (model != null) {
          app.updateBoolean(SensorTriggerEditKey.enabled, widget.rule!.enabled);
          // sensorOptions
          app.updateSingleSelect<SensorTriggerOption>(SensorTriggerEditKey.sensorOptions, model.sensorOptions);
          // aboveRole / underRole
          app.updateSingleSelect<ThresholdOperatorOption>(SensorTriggerEditKey.aboveRole, model.aboveOp);
          app.updateSingleSelect<ThresholdOperatorOption>(SensorTriggerEditKey.underRole, model.underOp);
          // aboveRelayOptions
          app.updateMultiSelect<SensorTriggerOption>(SensorTriggerEditKey.aboveRelayOptions, model.aboveRelayOptions);
          app.updateMultiSelect<SensorTriggerOption>(SensorTriggerEditKey.underRelayOptions, model.underRelayOptions);
          
          app.updateText(SensorTriggerEditKey.displayName, widget.rule!.displayName);
          app.updateText(SensorTriggerEditKey.aboveThreshold, model.aboveThreshold?.toString() ?? '');
          app.updateText(SensorTriggerEditKey.underThreshold, model.underThreshold?.toString() ?? '');
          app.updateText(SensorTriggerEditKey.aboveThresholdBetweenMin, model.aboveThresholdMin?.toString() ?? '');
          app.updateText(SensorTriggerEditKey.aboveThresholdBetweenMax, model.aboveThresholdMax?.toString() ?? '');
          app.updateText(SensorTriggerEditKey.underThresholdBetweenMin, model.underThresholdMin?.toString() ?? '');
          app.updateText(SensorTriggerEditKey.underThresholdBetweenMax, model.underThresholdMax?.toString() ?? '');
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // 1. 獲取資料流與當前 UI 選擇狀態
    final sensorOptionsAsync = ref.watch(filteredDeviceOptionsProvider(DeviceFeatureType.sense)).value;
    final relayOptionsAsync = ref.watch(filteredDeviceOptionsProvider(DeviceFeatureType.actuator)).value;
    final thresholdRoles = ref.watch(thresholdRoleOptionsProvider).value ?? [];

    final selectedAboveRole = ref.watch(appEditListTileProvider(SensorTriggerEditKey.aboveRole));
    final selectedUnderRole = ref.watch(appEditListTileProvider(SensorTriggerEditKey.underRole));
    
    final editModel = widget.operationMode == OperationMode.uiEdit ? widget.rule?.sensorTrigger : null;

    
    // print("sensorOptionsAsync: ${sensorOptionsAsync?.toJson()}");
    // print("relayOptionsAsync: ${relayOptionsAsync?.toJson()}");



    return Scaffold(
      appBar: AppBar(
        title: Text(widget.operationMode == OperationMode.uiEdit ? 'Edit Sensor Trigger' : 'New Sensor Trigger'),
        leading: IconButton(
          onPressed: () {
            // 返回列表前清空表單狀態
            AppFormReader(ref).clearKeys(SensorTriggerEditKey.allKeys);
            AppNav.pop(context);
          }, 
          icon: const Icon(Icons.arrow_back_rounded)
        ),
        actions: [
          IconButton(
            onPressed: () => onSaveFromRuleSensorTrigger(context, ref, widget.operationMode, widget.rule), 
            icon: const Icon(Icons.save_rounded)
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(8),
        children: [
          // Display Name
          AppEditListTile(
            title: 'Display Name',
            fieldKey: SensorTriggerEditKey.displayName,
            fieldInputType: FieldInputType.text,
            icon: Icons.text_fields_rounded,
            initialValue: widget.rule?.displayName,
          ),
          
          // Sensor Options
          AppRadioTile<SensorTriggerOption>(
            title: "Sensor Options", 
            fieldKey: SensorTriggerEditKey.sensorOptions, 
            options: sensorOptionsAsync ?? [], 
            labelMapper: (sensor) => "${sensor.displayName} - ${sensor.featureLabel}", 
            itemKey: (sensor) => sensor.uniqueId,
            initialValue: editModel?.sensorOptions,
          ), 

          const Divider(height: 32),

          // ------------------------ Above Threshold ------------------------ 
          Row(children: [
            Expanded(child: AppRadioTile<ThresholdOperatorOption>(
              title: 'Above Operator', 
              fieldKey: SensorTriggerEditKey.aboveRole, 
              options: thresholdRoles, 
              labelMapper: (role) => role.label, 
              itemKey: (role) => role.uniqueId,
              initialValue: editModel?.aboveOp ?? (thresholdRoles.isNotEmpty ? thresholdRoles.first : null),
            )),
            if (selectedAboveRole?.op != ThresholdOperator.between)
              Expanded(child: AppEditListTile(
                title: 'Above Threshold',
                fieldKey: SensorTriggerEditKey.aboveThreshold,
                fieldInputType: FieldInputType.double,
                initialValue: editModel?.aboveThreshold?.toString() ?? '0',
                icon: Icons.settings_input_component_rounded,
              ))
          ]),

          if (selectedAboveRole?.op == ThresholdOperator.between)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(children: [
                Expanded(child: AppEditListTile(
                  title: 'Min',
                  fieldKey: SensorTriggerEditKey.aboveThresholdBetweenMin,
                  fieldInputType: FieldInputType.int,
                  initialValue: editModel?.aboveThresholdMin?.toString() ?? '0',
                  icon: Icons.south_rounded,
                )),
                const SizedBox(width: 8),
                Expanded(child: AppEditListTile(
                  title: 'Max',
                  fieldKey: SensorTriggerEditKey.aboveThresholdBetweenMax,
                  fieldInputType: FieldInputType.int,
                  initialValue: editModel?.aboveThresholdMax?.toString() ?? '0',
                  icon: Icons.north_rounded,
                )),
              ]),
            ),

          AppMultiSelectionTile<SensorTriggerOption>(
            title: "Above Actuator Options",
            fieldKey: SensorTriggerEditKey.aboveRelayOptions,
            options: relayOptionsAsync ?? [],
            labelMapper: (data) => "${data.displayName} - ${data.featureLabel}",
            itemKey: (data) => data.uniqueId,
            initialValue: editModel?.aboveRelayOptions,
          ),

          const Divider(height: 32),
          
          // ------------------------ Under Threshold ------------------------ 
          Row(children: [
            Expanded(child: AppRadioTile<ThresholdOperatorOption>(
                title: 'Under Operator', 
                fieldKey: SensorTriggerEditKey.underRole, 
                options: thresholdRoles, 
                labelMapper: (role) => role.label, 
                itemKey: (role) => role.uniqueId,
                initialValue: editModel?.underOp ?? (thresholdRoles.length > 4 ? thresholdRoles[4] : (thresholdRoles.isNotEmpty ? thresholdRoles.first : null)),            
            )),
            if (selectedUnderRole?.op != ThresholdOperator.between)
              Expanded(child: AppEditListTile(
                title: 'Under Threshold',
                fieldKey: SensorTriggerEditKey.underThreshold,
                fieldInputType: FieldInputType.double,
                initialValue: editModel?.underThreshold?.toString() ?? '0',
                icon: Icons.settings_input_component_rounded,
              ))
          ]),
          if(selectedUnderRole?.op == ThresholdOperator.between)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(children: [
                Expanded(child: AppEditListTile(
                  title: 'Min',
                  fieldKey: SensorTriggerEditKey.underThresholdBetweenMin,
                  fieldInputType: FieldInputType.int,
                  initialValue: editModel?.underThresholdMin?.toString() ?? '0',
                  icon: Icons.south_rounded,
                )),
                const SizedBox(width: 8),
                Expanded(child: AppEditListTile(
                  title: 'Max',
                  fieldKey: SensorTriggerEditKey.underThresholdBetweenMax,
                  fieldInputType: FieldInputType.int,
                  initialValue: editModel?.underThresholdMax?.toString() ?? '0',
                  icon: Icons.north_rounded,
                )),
            ]),
          ),

          AppMultiSelectionTile<SensorTriggerOption>(
            title: "Under Actuator Options",
            fieldKey: SensorTriggerEditKey.underRelayOptions,
            options: relayOptionsAsync ?? [],
            labelMapper: (relay) => "${relay.displayName} - ${relay.featureLabel}",
            itemKey: (relay) => relay.uniqueId,
            initialValue: editModel?.underRelayOptions,
          ),

          const Divider(height: 32),

          AppSwitchListTile(
            title: 'Enabled', 
            subtitle: 'Rule Status', 
            icon: Icons.toggle_on_rounded, 
            fieldKey: SensorTriggerEditKey.enabled,
            initialValue: widget.rule?.enabled ?? true,
          ),
          
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}