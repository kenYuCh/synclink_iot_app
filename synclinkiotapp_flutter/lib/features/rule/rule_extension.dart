/*
Display Name: dsd
Sensor Options: dsfeee22 / water_flow
Above Role: >=
Above Threshold: 11
Above Relay Options: sdfjo3o / motion
Under Role: <
Under Threshold: 33
Under Relay Options: dsfeee22 / relay1
Enabled: true
*/
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';

extension SensorTriggerOptionExtension on SensorTriggerOption {
  // 增加你原本在 Flutter Model 裡的 function 或 getter
  String get uniqueId => "$serial - $featureName";
  // 也可以增加一般 method
  void printInfo() {
    print('Device: $displayName, Feature Type: $featureType');
  }
}

extension ThresholdOperatorOptionExtension on ThresholdOperatorOption {
  // 增加你原本在 Flutter Model 裡的 function 或 getter
  String get uniqueId => "$op - $label";
  // 也可以增加一般 method
  void printInfo() {
    print('Operator: $op, Label: $label');
  }
}

extension RuleSensorTriggerModelExtension on RuleSensorTriggerModel {
  // 增加你原本在 Flutter Model 裡的 function 或 getter
  String get uniqueId => "${sensorOptions.uniqueId} - ${aboveOp.uniqueId} - ${underOp.uniqueId}";
  // 也可以增加一般 method
  void printInfo() {
    print('Sensor Options: ${sensorOptions.uniqueId}, Above Operator: ${aboveOp.uniqueId}, Under Operator: ${underOp.uniqueId}');
  }
}



extension OperationModeX on OperationMode {
  // 標題切換
  String get appBarTitle {
    switch (this) {
      case OperationMode.uiCreate: return '新增項目';
      case OperationMode.uiEdit: return '編輯內容';
      case OperationMode.uiDetail: return '詳細資訊';
      default: return '檢視';
    }
  }
  // 按鈕文字切換
  String get submitButtonText {
    return this == OperationMode.uiCreate ? '立即建立' : '儲存變更';
  }
  // 控制欄位是否可編輯 (例如 Detail 模式下鎖定輸入)
  bool get canEdit => this == OperationMode.uiCreate || this == OperationMode.uiEdit;
  // 判斷是否為「編輯相關」模式
  bool get isFormMode => this == OperationMode.uiCreate || this == OperationMode.uiEdit;
}