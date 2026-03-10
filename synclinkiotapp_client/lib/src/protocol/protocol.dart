/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _i1;
import 'models/accessLevel.dart' as _i2;
import 'models/area.dart' as _i3;
import 'models/cache_value.dart' as _i4;
import 'models/device/device.dart' as _i5;
import 'models/device/device_activation_response.dart' as _i6;
import 'models/device/device_deature_type.dart' as _i7;
import 'models/device/device_feature.dart' as _i8;
import 'models/device/device_share.dart' as _i9;
import 'models/device/device_telemetry.dart' as _i10;
import 'models/device/pairing_token_payload.dart' as _i11;
import 'models/device/relay_action.dart' as _i12;
import 'models/device/relay_mode.dart' as _i13;
import 'models/file/stored_file.dart' as _i14;
import 'models/gemini_ai.dart' as _i15;
import 'models/group.dart' as _i16;
import 'models/group_member.dart' as _i17;
import 'models/helper/featureValue.dart' as _i18;
import 'models/helper/field_input_type.dart' as _i19;
import 'models/helper/operation_mode.dart' as _i20;
import 'models/helper/smtp.dart' as _i21;
import 'models/helper/status.dart' as _i22;
import 'models/helper/timescaledb_model.dart' as _i23;
import 'models/invitation.dart' as _i24;
import 'models/mqtt/mqtt_message_headers.dart' as _i25;
import 'models/mqtt/mqtt_transport.dart' as _i26;
import 'models/product/product.dart' as _i27;
import 'models/rule/rule_call_payload.dart' as _i28;
import 'models/rule/rule_model.dart' as _i29;
import 'models/rule/rule_relay_state.dart' as _i30;
import 'models/rule/rule_type.dart' as _i31;
import 'models/rule/schedules/rule_schedule_model.dart' as _i32;
import 'models/rule/schedules/schedule_timer.dart' as _i33;
import 'models/rule/schedules/weekend_model.dart' as _i34;
import 'models/rule/schedules/weekend_operator.dart' as _i35;
import 'models/rule/sensor_trigger/sensor_trigger_model.dart' as _i36;
import 'models/rule/sensor_trigger/sensor_trigger_option.dart' as _i37;
import 'models/rule/sensor_trigger/threshold_operator.dart' as _i38;
import 'models/rule/tasks/rule_task_model.dart' as _i39;
import 'models/rule/threshold_operator.dart' as _i40;
import 'models/rule/timers/rule_time_model.dart' as _i41;
import 'models/saas/active_service_point.dart' as _i42;
import 'models/saas/subscription.dart' as _i43;
import 'models/saas/subscription_plan.dart' as _i44;
import 'models/setting/profile.dart' as _i45;
import 'models/setting/reset_pwd.dart' as _i46;
import 'models/setting/theme.dart' as _i47;
import 'models/stream_room/stream_room.dart' as _i48;
import 'models/stream_room/stream_room_member.dart' as _i49;
import 'models/stream_room/stream_room_message.dart' as _i50;
import 'models/stream_room/user_stream_event.dart' as _i51;
import 'models/user/user_role.dart' as _i52;
import 'test_model/a_model.dart' as _i53;
import 'test_model/b_model.dart' as _i54;
import 'package:synclinkiotapp_client/src/protocol/models/device/device.dart'
    as _i55;
import 'package:synclinkiotapp_client/src/protocol/models/saas/active_service_point.dart'
    as _i56;
import 'package:synclinkiotapp_client/src/protocol/models/device/device_feature.dart'
    as _i57;
import 'package:synclinkiotapp_client/src/protocol/models/gemini_ai.dart'
    as _i58;
import 'package:synclinkiotapp_client/src/protocol/models/group.dart' as _i59;
import 'package:synclinkiotapp_client/src/protocol/models/group_member.dart'
    as _i60;
import 'package:synclinkiotapp_client/src/protocol/models/helper/timescaledb_model.dart'
    as _i61;
import 'package:synclinkiotapp_client/src/protocol/models/product/product.dart'
    as _i62;
import 'package:synclinkiotapp_client/src/protocol/models/rule/rule_model.dart'
    as _i63;
import 'package:synclinkiotapp_client/src/protocol/models/stream_room/stream_room_message.dart'
    as _i64;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i65;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i66;
export 'models/accessLevel.dart';
export 'models/area.dart';
export 'models/cache_value.dart';
export 'models/device/device.dart';
export 'models/device/device_activation_response.dart';
export 'models/device/device_deature_type.dart';
export 'models/device/device_feature.dart';
export 'models/device/device_share.dart';
export 'models/device/device_telemetry.dart';
export 'models/device/pairing_token_payload.dart';
export 'models/device/relay_action.dart';
export 'models/device/relay_mode.dart';
export 'models/file/stored_file.dart';
export 'models/gemini_ai.dart';
export 'models/group.dart';
export 'models/group_member.dart';
export 'models/helper/featureValue.dart';
export 'models/helper/field_input_type.dart';
export 'models/helper/operation_mode.dart';
export 'models/helper/smtp.dart';
export 'models/helper/status.dart';
export 'models/helper/timescaledb_model.dart';
export 'models/invitation.dart';
export 'models/mqtt/mqtt_message_headers.dart';
export 'models/mqtt/mqtt_transport.dart';
export 'models/product/product.dart';
export 'models/rule/rule_call_payload.dart';
export 'models/rule/rule_model.dart';
export 'models/rule/rule_relay_state.dart';
export 'models/rule/rule_type.dart';
export 'models/rule/schedules/rule_schedule_model.dart';
export 'models/rule/schedules/schedule_timer.dart';
export 'models/rule/schedules/weekend_model.dart';
export 'models/rule/schedules/weekend_operator.dart';
export 'models/rule/sensor_trigger/sensor_trigger_model.dart';
export 'models/rule/sensor_trigger/sensor_trigger_option.dart';
export 'models/rule/sensor_trigger/threshold_operator.dart';
export 'models/rule/tasks/rule_task_model.dart';
export 'models/rule/threshold_operator.dart';
export 'models/rule/timers/rule_time_model.dart';
export 'models/saas/active_service_point.dart';
export 'models/saas/subscription.dart';
export 'models/saas/subscription_plan.dart';
export 'models/setting/profile.dart';
export 'models/setting/reset_pwd.dart';
export 'models/setting/theme.dart';
export 'models/stream_room/stream_room.dart';
export 'models/stream_room/stream_room_member.dart';
export 'models/stream_room/stream_room_message.dart';
export 'models/stream_room/user_stream_event.dart';
export 'models/user/user_role.dart';
export 'test_model/a_model.dart';
export 'test_model/b_model.dart';
export 'client.dart';

class Protocol extends _i1.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static String? getClassNameFromObjectJson(dynamic data) {
    if (data is! Map) return null;
    final className = data['__className__'] as String?;
    return className;
  }

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;

    final dataClassName = getClassNameFromObjectJson(data);
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on FormatException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i2.AccessLevel) {
      return _i2.AccessLevel.fromJson(data) as T;
    }
    if (t == _i3.Area) {
      return _i3.Area.fromJson(data) as T;
    }
    if (t == _i4.CacheValue) {
      return _i4.CacheValue.fromJson(data) as T;
    }
    if (t == _i5.Device) {
      return _i5.Device.fromJson(data) as T;
    }
    if (t == _i6.DeviceActivationResponse) {
      return _i6.DeviceActivationResponse.fromJson(data) as T;
    }
    if (t == _i7.DeviceFeatureType) {
      return _i7.DeviceFeatureType.fromJson(data) as T;
    }
    if (t == _i8.DeviceFeatureName) {
      return _i8.DeviceFeatureName.fromJson(data) as T;
    }
    if (t == _i9.DeviceShare) {
      return _i9.DeviceShare.fromJson(data) as T;
    }
    if (t == _i10.DeviceTelemetry) {
      return _i10.DeviceTelemetry.fromJson(data) as T;
    }
    if (t == _i11.PairingTokenPayload) {
      return _i11.PairingTokenPayload.fromJson(data) as T;
    }
    if (t == _i12.RelayAction) {
      return _i12.RelayAction.fromJson(data) as T;
    }
    if (t == _i13.RelayMode) {
      return _i13.RelayMode.fromJson(data) as T;
    }
    if (t == _i14.StoredFile) {
      return _i14.StoredFile.fromJson(data) as T;
    }
    if (t == _i15.GeminiAiModel) {
      return _i15.GeminiAiModel.fromJson(data) as T;
    }
    if (t == _i16.Group) {
      return _i16.Group.fromJson(data) as T;
    }
    if (t == _i17.GroupMember) {
      return _i17.GroupMember.fromJson(data) as T;
    }
    if (t == _i18.FeatureValue) {
      return _i18.FeatureValue.fromJson(data) as T;
    }
    if (t == _i19.FieldInputType) {
      return _i19.FieldInputType.fromJson(data) as T;
    }
    if (t == _i20.OperationMode) {
      return _i20.OperationMode.fromJson(data) as T;
    }
    if (t == _i21.SMTP) {
      return _i21.SMTP.fromJson(data) as T;
    }
    if (t == _i22.StatusType) {
      return _i22.StatusType.fromJson(data) as T;
    }
    if (t == _i23.DataFeature) {
      return _i23.DataFeature.fromJson(data) as T;
    }
    if (t == _i24.Invitation) {
      return _i24.Invitation.fromJson(data) as T;
    }
    if (t == _i25.MqttMessageHeaders) {
      return _i25.MqttMessageHeaders.fromJson(data) as T;
    }
    if (t == _i26.MqttTransport) {
      return _i26.MqttTransport.fromJson(data) as T;
    }
    if (t == _i27.Product) {
      return _i27.Product.fromJson(data) as T;
    }
    if (t == _i28.RuleCallPayload) {
      return _i28.RuleCallPayload.fromJson(data) as T;
    }
    if (t == _i29.AutomationRule) {
      return _i29.AutomationRule.fromJson(data) as T;
    }
    if (t == _i30.StringHolder) {
      return _i30.StringHolder.fromJson(data) as T;
    }
    if (t == _i31.RuleType) {
      return _i31.RuleType.fromJson(data) as T;
    }
    if (t == _i32.RuleScheduleModel) {
      return _i32.RuleScheduleModel.fromJson(data) as T;
    }
    if (t == _i33.ScheduleTimer) {
      return _i33.ScheduleTimer.fromJson(data) as T;
    }
    if (t == _i34.Weekend) {
      return _i34.Weekend.fromJson(data) as T;
    }
    if (t == _i35.WeekendOperatorOption) {
      return _i35.WeekendOperatorOption.fromJson(data) as T;
    }
    if (t == _i36.RuleSensorTriggerModel) {
      return _i36.RuleSensorTriggerModel.fromJson(data) as T;
    }
    if (t == _i37.SensorTriggerOption) {
      return _i37.SensorTriggerOption.fromJson(data) as T;
    }
    if (t == _i38.ThresholdOperatorOption) {
      return _i38.ThresholdOperatorOption.fromJson(data) as T;
    }
    if (t == _i39.RuleManualTaskModel) {
      return _i39.RuleManualTaskModel.fromJson(data) as T;
    }
    if (t == _i40.ThresholdOperator) {
      return _i40.ThresholdOperator.fromJson(data) as T;
    }
    if (t == _i41.RuleTimerModel) {
      return _i41.RuleTimerModel.fromJson(data) as T;
    }
    if (t == _i42.ActiveServicePoint) {
      return _i42.ActiveServicePoint.fromJson(data) as T;
    }
    if (t == _i43.Subscription) {
      return _i43.Subscription.fromJson(data) as T;
    }
    if (t == _i44.SubscriptionPlan) {
      return _i44.SubscriptionPlan.fromJson(data) as T;
    }
    if (t == _i45.ProfileModel) {
      return _i45.ProfileModel.fromJson(data) as T;
    }
    if (t == _i46.RestPasswordModel) {
      return _i46.RestPasswordModel.fromJson(data) as T;
    }
    if (t == _i47.ThemeModel) {
      return _i47.ThemeModel.fromJson(data) as T;
    }
    if (t == _i48.StreamRoom) {
      return _i48.StreamRoom.fromJson(data) as T;
    }
    if (t == _i49.StreamRoomMember) {
      return _i49.StreamRoomMember.fromJson(data) as T;
    }
    if (t == _i50.StreamRoomMessage) {
      return _i50.StreamRoomMessage.fromJson(data) as T;
    }
    if (t == _i51.UserStreamEvent) {
      return _i51.UserStreamEvent.fromJson(data) as T;
    }
    if (t == _i52.UserRole) {
      return _i52.UserRole.fromJson(data) as T;
    }
    if (t == _i53.AModel) {
      return _i53.AModel.fromJson(data) as T;
    }
    if (t == _i54.BModel) {
      return _i54.BModel.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.AccessLevel?>()) {
      return (data != null ? _i2.AccessLevel.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.Area?>()) {
      return (data != null ? _i3.Area.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.CacheValue?>()) {
      return (data != null ? _i4.CacheValue.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.Device?>()) {
      return (data != null ? _i5.Device.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.DeviceActivationResponse?>()) {
      return (data != null ? _i6.DeviceActivationResponse.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i7.DeviceFeatureType?>()) {
      return (data != null ? _i7.DeviceFeatureType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.DeviceFeatureName?>()) {
      return (data != null ? _i8.DeviceFeatureName.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.DeviceShare?>()) {
      return (data != null ? _i9.DeviceShare.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.DeviceTelemetry?>()) {
      return (data != null ? _i10.DeviceTelemetry.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i11.PairingTokenPayload?>()) {
      return (data != null ? _i11.PairingTokenPayload.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i12.RelayAction?>()) {
      return (data != null ? _i12.RelayAction.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i13.RelayMode?>()) {
      return (data != null ? _i13.RelayMode.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i14.StoredFile?>()) {
      return (data != null ? _i14.StoredFile.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i15.GeminiAiModel?>()) {
      return (data != null ? _i15.GeminiAiModel.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i16.Group?>()) {
      return (data != null ? _i16.Group.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i17.GroupMember?>()) {
      return (data != null ? _i17.GroupMember.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i18.FeatureValue?>()) {
      return (data != null ? _i18.FeatureValue.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i19.FieldInputType?>()) {
      return (data != null ? _i19.FieldInputType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i20.OperationMode?>()) {
      return (data != null ? _i20.OperationMode.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i21.SMTP?>()) {
      return (data != null ? _i21.SMTP.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i22.StatusType?>()) {
      return (data != null ? _i22.StatusType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i23.DataFeature?>()) {
      return (data != null ? _i23.DataFeature.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i24.Invitation?>()) {
      return (data != null ? _i24.Invitation.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i25.MqttMessageHeaders?>()) {
      return (data != null ? _i25.MqttMessageHeaders.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i26.MqttTransport?>()) {
      return (data != null ? _i26.MqttTransport.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i27.Product?>()) {
      return (data != null ? _i27.Product.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i28.RuleCallPayload?>()) {
      return (data != null ? _i28.RuleCallPayload.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i29.AutomationRule?>()) {
      return (data != null ? _i29.AutomationRule.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i30.StringHolder?>()) {
      return (data != null ? _i30.StringHolder.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i31.RuleType?>()) {
      return (data != null ? _i31.RuleType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i32.RuleScheduleModel?>()) {
      return (data != null ? _i32.RuleScheduleModel.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i33.ScheduleTimer?>()) {
      return (data != null ? _i33.ScheduleTimer.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i34.Weekend?>()) {
      return (data != null ? _i34.Weekend.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i35.WeekendOperatorOption?>()) {
      return (data != null ? _i35.WeekendOperatorOption.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i36.RuleSensorTriggerModel?>()) {
      return (data != null ? _i36.RuleSensorTriggerModel.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i37.SensorTriggerOption?>()) {
      return (data != null ? _i37.SensorTriggerOption.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i38.ThresholdOperatorOption?>()) {
      return (data != null ? _i38.ThresholdOperatorOption.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i39.RuleManualTaskModel?>()) {
      return (data != null ? _i39.RuleManualTaskModel.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i40.ThresholdOperator?>()) {
      return (data != null ? _i40.ThresholdOperator.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i41.RuleTimerModel?>()) {
      return (data != null ? _i41.RuleTimerModel.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i42.ActiveServicePoint?>()) {
      return (data != null ? _i42.ActiveServicePoint.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i43.Subscription?>()) {
      return (data != null ? _i43.Subscription.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i44.SubscriptionPlan?>()) {
      return (data != null ? _i44.SubscriptionPlan.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i45.ProfileModel?>()) {
      return (data != null ? _i45.ProfileModel.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i46.RestPasswordModel?>()) {
      return (data != null ? _i46.RestPasswordModel.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i47.ThemeModel?>()) {
      return (data != null ? _i47.ThemeModel.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i48.StreamRoom?>()) {
      return (data != null ? _i48.StreamRoom.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i49.StreamRoomMember?>()) {
      return (data != null ? _i49.StreamRoomMember.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i50.StreamRoomMessage?>()) {
      return (data != null ? _i50.StreamRoomMessage.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i51.UserStreamEvent?>()) {
      return (data != null ? _i51.UserStreamEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i52.UserRole?>()) {
      return (data != null ? _i52.UserRole.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i53.AModel?>()) {
      return (data != null ? _i53.AModel.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i54.BModel?>()) {
      return (data != null ? _i54.BModel.fromJson(data) : null) as T;
    }
    if (t == List<_i8.DeviceFeatureName?>) {
      return (data as List)
              .map((e) => deserialize<_i8.DeviceFeatureName?>(e))
              .toList()
          as T;
    }
    if (t == List<_i3.Area>) {
      return (data as List).map((e) => deserialize<_i3.Area>(e)).toList() as T;
    }
    if (t == _i1.getType<List<_i3.Area>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<_i3.Area>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_i18.FeatureValue?>) {
      return (data as List)
              .map((e) => deserialize<_i18.FeatureValue?>(e))
              .toList()
          as T;
    }
    if (t == List<_i8.DeviceFeatureName>) {
      return (data as List)
              .map((e) => deserialize<_i8.DeviceFeatureName>(e))
              .toList()
          as T;
    }
    if (t == _i1.getType<List<_i8.DeviceFeatureName>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_i8.DeviceFeatureName>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_i37.SensorTriggerOption>) {
      return (data as List)
              .map((e) => deserialize<_i37.SensorTriggerOption>(e))
              .toList()
          as T;
    }
    if (t == _i1.getType<List<_i37.SensorTriggerOption>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_i37.SensorTriggerOption>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_i33.ScheduleTimer>) {
      return (data as List)
              .map((e) => deserialize<_i33.ScheduleTimer>(e))
              .toList()
          as T;
    }
    if (t == List<_i55.Device>) {
      return (data as List).map((e) => deserialize<_i55.Device>(e)).toList()
          as T;
    }
    if (t == _i1.getType<List<_i55.Device>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<_i55.Device>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_i56.ActiveServicePoint>) {
      return (data as List)
              .map((e) => deserialize<_i56.ActiveServicePoint>(e))
              .toList()
          as T;
    }
    if (t == List<_i57.DeviceFeatureName>) {
      return (data as List)
              .map((e) => deserialize<_i57.DeviceFeatureName>(e))
              .toList()
          as T;
    }
    if (t == _i1.getType<List<_i57.DeviceFeatureName>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_i57.DeviceFeatureName>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_i58.GeminiAiModel>) {
      return (data as List)
              .map((e) => deserialize<_i58.GeminiAiModel>(e))
              .toList()
          as T;
    }
    if (t == _i1.getType<List<_i58.GeminiAiModel>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_i58.GeminiAiModel>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_i59.Group>) {
      return (data as List).map((e) => deserialize<_i59.Group>(e)).toList()
          as T;
    }
    if (t == _i1.getType<List<_i59.Group>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<_i59.Group>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_i60.GroupMember>) {
      return (data as List)
              .map((e) => deserialize<_i60.GroupMember>(e))
              .toList()
          as T;
    }
    if (t == _i1.getType<List<_i60.GroupMember>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_i60.GroupMember>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_i61.DataFeature>) {
      return (data as List)
              .map((e) => deserialize<_i61.DataFeature>(e))
              .toList()
          as T;
    }
    if (t == _i1.getType<List<_i61.DataFeature>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_i61.DataFeature>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_i62.Product>) {
      return (data as List).map((e) => deserialize<_i62.Product>(e)).toList()
          as T;
    }
    if (t == List<_i63.AutomationRule>) {
      return (data as List)
              .map((e) => deserialize<_i63.AutomationRule>(e))
              .toList()
          as T;
    }
    if (t == Map<String, dynamic>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<dynamic>(v)),
          )
          as T;
    }
    if (t == _i1.getType<Map<String, dynamic>?>()) {
      return (data != null
              ? (data as Map).map(
                  (k, v) =>
                      MapEntry(deserialize<String>(k), deserialize<dynamic>(v)),
                )
              : null)
          as T;
    }
    if (t == List<_i64.StreamRoomMessage>) {
      return (data as List)
              .map((e) => deserialize<_i64.StreamRoomMessage>(e))
              .toList()
          as T;
    }
    try {
      return _i65.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i66.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i2.AccessLevel => 'AccessLevel',
      _i3.Area => 'Area',
      _i4.CacheValue => 'CacheValue',
      _i5.Device => 'Device',
      _i6.DeviceActivationResponse => 'DeviceActivationResponse',
      _i7.DeviceFeatureType => 'DeviceFeatureType',
      _i8.DeviceFeatureName => 'DeviceFeatureName',
      _i9.DeviceShare => 'DeviceShare',
      _i10.DeviceTelemetry => 'DeviceTelemetry',
      _i11.PairingTokenPayload => 'PairingTokenPayload',
      _i12.RelayAction => 'RelayAction',
      _i13.RelayMode => 'RelayMode',
      _i14.StoredFile => 'StoredFile',
      _i15.GeminiAiModel => 'GeminiAiModel',
      _i16.Group => 'Group',
      _i17.GroupMember => 'GroupMember',
      _i18.FeatureValue => 'FeatureValue',
      _i19.FieldInputType => 'FieldInputType',
      _i20.OperationMode => 'OperationMode',
      _i21.SMTP => 'SMTP',
      _i22.StatusType => 'StatusType',
      _i23.DataFeature => 'DataFeature',
      _i24.Invitation => 'Invitation',
      _i25.MqttMessageHeaders => 'MqttMessageHeaders',
      _i26.MqttTransport => 'MqttTransport',
      _i27.Product => 'Product',
      _i28.RuleCallPayload => 'RuleCallPayload',
      _i29.AutomationRule => 'AutomationRule',
      _i30.StringHolder => 'StringHolder',
      _i31.RuleType => 'RuleType',
      _i32.RuleScheduleModel => 'RuleScheduleModel',
      _i33.ScheduleTimer => 'ScheduleTimer',
      _i34.Weekend => 'Weekend',
      _i35.WeekendOperatorOption => 'WeekendOperatorOption',
      _i36.RuleSensorTriggerModel => 'RuleSensorTriggerModel',
      _i37.SensorTriggerOption => 'SensorTriggerOption',
      _i38.ThresholdOperatorOption => 'ThresholdOperatorOption',
      _i39.RuleManualTaskModel => 'RuleManualTaskModel',
      _i40.ThresholdOperator => 'ThresholdOperator',
      _i41.RuleTimerModel => 'RuleTimerModel',
      _i42.ActiveServicePoint => 'ActiveServicePoint',
      _i43.Subscription => 'Subscription',
      _i44.SubscriptionPlan => 'SubscriptionPlan',
      _i45.ProfileModel => 'ProfileModel',
      _i46.RestPasswordModel => 'RestPasswordModel',
      _i47.ThemeModel => 'ThemeModel',
      _i48.StreamRoom => 'StreamRoom',
      _i49.StreamRoomMember => 'StreamRoomMember',
      _i50.StreamRoomMessage => 'StreamRoomMessage',
      _i51.UserStreamEvent => 'UserStreamEvent',
      _i52.UserRole => 'UserRole',
      _i53.AModel => 'AModel',
      _i54.BModel => 'BModel',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'synclinkiotapp.',
        '',
      );
    }

    switch (data) {
      case _i2.AccessLevel():
        return 'AccessLevel';
      case _i3.Area():
        return 'Area';
      case _i4.CacheValue():
        return 'CacheValue';
      case _i5.Device():
        return 'Device';
      case _i6.DeviceActivationResponse():
        return 'DeviceActivationResponse';
      case _i7.DeviceFeatureType():
        return 'DeviceFeatureType';
      case _i8.DeviceFeatureName():
        return 'DeviceFeatureName';
      case _i9.DeviceShare():
        return 'DeviceShare';
      case _i10.DeviceTelemetry():
        return 'DeviceTelemetry';
      case _i11.PairingTokenPayload():
        return 'PairingTokenPayload';
      case _i12.RelayAction():
        return 'RelayAction';
      case _i13.RelayMode():
        return 'RelayMode';
      case _i14.StoredFile():
        return 'StoredFile';
      case _i15.GeminiAiModel():
        return 'GeminiAiModel';
      case _i16.Group():
        return 'Group';
      case _i17.GroupMember():
        return 'GroupMember';
      case _i18.FeatureValue():
        return 'FeatureValue';
      case _i19.FieldInputType():
        return 'FieldInputType';
      case _i20.OperationMode():
        return 'OperationMode';
      case _i21.SMTP():
        return 'SMTP';
      case _i22.StatusType():
        return 'StatusType';
      case _i23.DataFeature():
        return 'DataFeature';
      case _i24.Invitation():
        return 'Invitation';
      case _i25.MqttMessageHeaders():
        return 'MqttMessageHeaders';
      case _i26.MqttTransport():
        return 'MqttTransport';
      case _i27.Product():
        return 'Product';
      case _i28.RuleCallPayload():
        return 'RuleCallPayload';
      case _i29.AutomationRule():
        return 'AutomationRule';
      case _i30.StringHolder():
        return 'StringHolder';
      case _i31.RuleType():
        return 'RuleType';
      case _i32.RuleScheduleModel():
        return 'RuleScheduleModel';
      case _i33.ScheduleTimer():
        return 'ScheduleTimer';
      case _i34.Weekend():
        return 'Weekend';
      case _i35.WeekendOperatorOption():
        return 'WeekendOperatorOption';
      case _i36.RuleSensorTriggerModel():
        return 'RuleSensorTriggerModel';
      case _i37.SensorTriggerOption():
        return 'SensorTriggerOption';
      case _i38.ThresholdOperatorOption():
        return 'ThresholdOperatorOption';
      case _i39.RuleManualTaskModel():
        return 'RuleManualTaskModel';
      case _i40.ThresholdOperator():
        return 'ThresholdOperator';
      case _i41.RuleTimerModel():
        return 'RuleTimerModel';
      case _i42.ActiveServicePoint():
        return 'ActiveServicePoint';
      case _i43.Subscription():
        return 'Subscription';
      case _i44.SubscriptionPlan():
        return 'SubscriptionPlan';
      case _i45.ProfileModel():
        return 'ProfileModel';
      case _i46.RestPasswordModel():
        return 'RestPasswordModel';
      case _i47.ThemeModel():
        return 'ThemeModel';
      case _i48.StreamRoom():
        return 'StreamRoom';
      case _i49.StreamRoomMember():
        return 'StreamRoomMember';
      case _i50.StreamRoomMessage():
        return 'StreamRoomMessage';
      case _i51.UserStreamEvent():
        return 'UserStreamEvent';
      case _i52.UserRole():
        return 'UserRole';
      case _i53.AModel():
        return 'AModel';
      case _i54.BModel():
        return 'BModel';
    }
    className = _i65.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_idp.$className';
    }
    className = _i66.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_core.$className';
    }
    if (data is List<_i56.ActiveServicePoint>) {
      return 'List<ActiveServicePoint>';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AccessLevel') {
      return deserialize<_i2.AccessLevel>(data['data']);
    }
    if (dataClassName == 'Area') {
      return deserialize<_i3.Area>(data['data']);
    }
    if (dataClassName == 'CacheValue') {
      return deserialize<_i4.CacheValue>(data['data']);
    }
    if (dataClassName == 'Device') {
      return deserialize<_i5.Device>(data['data']);
    }
    if (dataClassName == 'DeviceActivationResponse') {
      return deserialize<_i6.DeviceActivationResponse>(data['data']);
    }
    if (dataClassName == 'DeviceFeatureType') {
      return deserialize<_i7.DeviceFeatureType>(data['data']);
    }
    if (dataClassName == 'DeviceFeatureName') {
      return deserialize<_i8.DeviceFeatureName>(data['data']);
    }
    if (dataClassName == 'DeviceShare') {
      return deserialize<_i9.DeviceShare>(data['data']);
    }
    if (dataClassName == 'DeviceTelemetry') {
      return deserialize<_i10.DeviceTelemetry>(data['data']);
    }
    if (dataClassName == 'PairingTokenPayload') {
      return deserialize<_i11.PairingTokenPayload>(data['data']);
    }
    if (dataClassName == 'RelayAction') {
      return deserialize<_i12.RelayAction>(data['data']);
    }
    if (dataClassName == 'RelayMode') {
      return deserialize<_i13.RelayMode>(data['data']);
    }
    if (dataClassName == 'StoredFile') {
      return deserialize<_i14.StoredFile>(data['data']);
    }
    if (dataClassName == 'GeminiAiModel') {
      return deserialize<_i15.GeminiAiModel>(data['data']);
    }
    if (dataClassName == 'Group') {
      return deserialize<_i16.Group>(data['data']);
    }
    if (dataClassName == 'GroupMember') {
      return deserialize<_i17.GroupMember>(data['data']);
    }
    if (dataClassName == 'FeatureValue') {
      return deserialize<_i18.FeatureValue>(data['data']);
    }
    if (dataClassName == 'FieldInputType') {
      return deserialize<_i19.FieldInputType>(data['data']);
    }
    if (dataClassName == 'OperationMode') {
      return deserialize<_i20.OperationMode>(data['data']);
    }
    if (dataClassName == 'SMTP') {
      return deserialize<_i21.SMTP>(data['data']);
    }
    if (dataClassName == 'StatusType') {
      return deserialize<_i22.StatusType>(data['data']);
    }
    if (dataClassName == 'DataFeature') {
      return deserialize<_i23.DataFeature>(data['data']);
    }
    if (dataClassName == 'Invitation') {
      return deserialize<_i24.Invitation>(data['data']);
    }
    if (dataClassName == 'MqttMessageHeaders') {
      return deserialize<_i25.MqttMessageHeaders>(data['data']);
    }
    if (dataClassName == 'MqttTransport') {
      return deserialize<_i26.MqttTransport>(data['data']);
    }
    if (dataClassName == 'Product') {
      return deserialize<_i27.Product>(data['data']);
    }
    if (dataClassName == 'RuleCallPayload') {
      return deserialize<_i28.RuleCallPayload>(data['data']);
    }
    if (dataClassName == 'AutomationRule') {
      return deserialize<_i29.AutomationRule>(data['data']);
    }
    if (dataClassName == 'StringHolder') {
      return deserialize<_i30.StringHolder>(data['data']);
    }
    if (dataClassName == 'RuleType') {
      return deserialize<_i31.RuleType>(data['data']);
    }
    if (dataClassName == 'RuleScheduleModel') {
      return deserialize<_i32.RuleScheduleModel>(data['data']);
    }
    if (dataClassName == 'ScheduleTimer') {
      return deserialize<_i33.ScheduleTimer>(data['data']);
    }
    if (dataClassName == 'Weekend') {
      return deserialize<_i34.Weekend>(data['data']);
    }
    if (dataClassName == 'WeekendOperatorOption') {
      return deserialize<_i35.WeekendOperatorOption>(data['data']);
    }
    if (dataClassName == 'RuleSensorTriggerModel') {
      return deserialize<_i36.RuleSensorTriggerModel>(data['data']);
    }
    if (dataClassName == 'SensorTriggerOption') {
      return deserialize<_i37.SensorTriggerOption>(data['data']);
    }
    if (dataClassName == 'ThresholdOperatorOption') {
      return deserialize<_i38.ThresholdOperatorOption>(data['data']);
    }
    if (dataClassName == 'RuleManualTaskModel') {
      return deserialize<_i39.RuleManualTaskModel>(data['data']);
    }
    if (dataClassName == 'ThresholdOperator') {
      return deserialize<_i40.ThresholdOperator>(data['data']);
    }
    if (dataClassName == 'RuleTimerModel') {
      return deserialize<_i41.RuleTimerModel>(data['data']);
    }
    if (dataClassName == 'ActiveServicePoint') {
      return deserialize<_i42.ActiveServicePoint>(data['data']);
    }
    if (dataClassName == 'Subscription') {
      return deserialize<_i43.Subscription>(data['data']);
    }
    if (dataClassName == 'SubscriptionPlan') {
      return deserialize<_i44.SubscriptionPlan>(data['data']);
    }
    if (dataClassName == 'ProfileModel') {
      return deserialize<_i45.ProfileModel>(data['data']);
    }
    if (dataClassName == 'RestPasswordModel') {
      return deserialize<_i46.RestPasswordModel>(data['data']);
    }
    if (dataClassName == 'ThemeModel') {
      return deserialize<_i47.ThemeModel>(data['data']);
    }
    if (dataClassName == 'StreamRoom') {
      return deserialize<_i48.StreamRoom>(data['data']);
    }
    if (dataClassName == 'StreamRoomMember') {
      return deserialize<_i49.StreamRoomMember>(data['data']);
    }
    if (dataClassName == 'StreamRoomMessage') {
      return deserialize<_i50.StreamRoomMessage>(data['data']);
    }
    if (dataClassName == 'UserStreamEvent') {
      return deserialize<_i51.UserStreamEvent>(data['data']);
    }
    if (dataClassName == 'UserRole') {
      return deserialize<_i52.UserRole>(data['data']);
    }
    if (dataClassName == 'AModel') {
      return deserialize<_i53.AModel>(data['data']);
    }
    if (dataClassName == 'BModel') {
      return deserialize<_i54.BModel>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _i65.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _i66.Protocol().deserializeByClassName(data);
    }
    if (dataClassName == 'List<ActiveServicePoint>') {
      return deserialize<List<_i56.ActiveServicePoint>>(data['data']);
    }
    return super.deserializeByClassName(data);
  }

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _i65.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _i66.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
