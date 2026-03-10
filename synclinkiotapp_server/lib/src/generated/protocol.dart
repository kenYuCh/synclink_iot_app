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
import 'package:serverpod/serverpod.dart' as _i1;
import 'package:serverpod/protocol.dart' as _i2;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _i3;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _i4;
import 'models/accessLevel.dart' as _i5;
import 'models/area.dart' as _i6;
import 'models/cache_value.dart' as _i7;
import 'models/device/device.dart' as _i8;
import 'models/device/device_activation_response.dart' as _i9;
import 'models/device/device_deature_type.dart' as _i10;
import 'models/device/device_feature.dart' as _i11;
import 'models/device/device_share.dart' as _i12;
import 'models/device/device_telemetry.dart' as _i13;
import 'models/device/pairing_token_payload.dart' as _i14;
import 'models/device/relay_action.dart' as _i15;
import 'models/device/relay_mode.dart' as _i16;
import 'models/file/stored_file.dart' as _i17;
import 'models/gemini_ai.dart' as _i18;
import 'models/group.dart' as _i19;
import 'models/group_member.dart' as _i20;
import 'models/helper/featureValue.dart' as _i21;
import 'models/helper/field_input_type.dart' as _i22;
import 'models/helper/operation_mode.dart' as _i23;
import 'models/helper/smtp.dart' as _i24;
import 'models/helper/status.dart' as _i25;
import 'models/helper/timescaledb_model.dart' as _i26;
import 'models/invitation.dart' as _i27;
import 'models/mqtt/mqtt_message_headers.dart' as _i28;
import 'models/mqtt/mqtt_transport.dart' as _i29;
import 'models/product/product.dart' as _i30;
import 'models/rule/rule_call_payload.dart' as _i31;
import 'models/rule/rule_model.dart' as _i32;
import 'models/rule/rule_relay_state.dart' as _i33;
import 'models/rule/rule_type.dart' as _i34;
import 'models/rule/schedules/rule_schedule_model.dart' as _i35;
import 'models/rule/schedules/schedule_timer.dart' as _i36;
import 'models/rule/schedules/weekend_model.dart' as _i37;
import 'models/rule/schedules/weekend_operator.dart' as _i38;
import 'models/rule/sensor_trigger/sensor_trigger_model.dart' as _i39;
import 'models/rule/sensor_trigger/sensor_trigger_option.dart' as _i40;
import 'models/rule/sensor_trigger/threshold_operator.dart' as _i41;
import 'models/rule/tasks/rule_task_model.dart' as _i42;
import 'models/rule/threshold_operator.dart' as _i43;
import 'models/rule/timers/rule_time_model.dart' as _i44;
import 'models/saas/active_service_point.dart' as _i45;
import 'models/saas/subscription.dart' as _i46;
import 'models/saas/subscription_plan.dart' as _i47;
import 'models/setting/profile.dart' as _i48;
import 'models/setting/reset_pwd.dart' as _i49;
import 'models/setting/theme.dart' as _i50;
import 'models/stream_room/stream_room.dart' as _i51;
import 'models/stream_room/stream_room_member.dart' as _i52;
import 'models/stream_room/stream_room_message.dart' as _i53;
import 'models/stream_room/user_stream_event.dart' as _i54;
import 'models/user/user_role.dart' as _i55;
import 'test_model/a_model.dart' as _i56;
import 'test_model/b_model.dart' as _i57;
import 'package:synclinkiotapp_server/src/generated/models/device/device.dart'
    as _i58;
import 'package:synclinkiotapp_server/src/generated/models/saas/active_service_point.dart'
    as _i59;
import 'package:synclinkiotapp_server/src/generated/models/device/device_feature.dart'
    as _i60;
import 'package:synclinkiotapp_server/src/generated/models/gemini_ai.dart'
    as _i61;
import 'package:synclinkiotapp_server/src/generated/models/group.dart' as _i62;
import 'package:synclinkiotapp_server/src/generated/models/group_member.dart'
    as _i63;
import 'package:synclinkiotapp_server/src/generated/models/helper/timescaledb_model.dart'
    as _i64;
import 'package:synclinkiotapp_server/src/generated/models/product/product.dart'
    as _i65;
import 'package:synclinkiotapp_server/src/generated/models/rule/rule_model.dart'
    as _i66;
import 'package:synclinkiotapp_server/src/generated/models/stream_room/stream_room_message.dart'
    as _i67;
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

class Protocol extends _i1.SerializationManagerServer {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static final List<_i2.TableDefinition> targetTableDefinitions = [
    _i2.TableDefinition(
      name: 'a_model',
      dartName: 'AModel',
      schema: 'public',
      module: 'synclinkiotapp',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'a_model_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'bModelId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'a_model_fk_0',
          columns: ['bModelId'],
          referenceTable: 'b_model',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'a_model_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'a_model_name_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'name',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'active_service_point',
      dartName: 'ActiveServicePoint',
      schema: 'public',
      module: 'synclinkiotapp',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'active_service_point_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'deviceId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'featureId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'isPaid',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _i2.ColumnDefinition(
          name: 'monthlyPrice',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '5.0',
        ),
        _i2.ColumnDefinition(
          name: 'lastValue',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'active_service_point_fk_0',
          columns: ['deviceId'],
          referenceTable: 'device',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'active_service_point_fk_1',
          columns: ['featureId'],
          referenceTable: 'device_feature_name',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'active_service_point_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'area',
      dartName: 'Area',
      schema: 'public',
      module: 'synclinkiotapp',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'area_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'groupId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'parentId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'area_fk_0',
          columns: ['groupId'],
          referenceTable: 'group',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'area_fk_1',
          columns: ['parentId'],
          referenceTable: 'area',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'area_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'automation_rule',
      dartName: 'AutomationRule',
      schema: 'public',
      module: 'synclinkiotapp',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'automation_rule_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'displayName',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'enabled',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _i2.ColumnDefinition(
          name: 'tag',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RuleType',
        ),
        _i2.ColumnDefinition(
          name: 'authUserId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'sensorTriggerId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'manualTaskId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'timerId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'scheduleId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'automation_rule_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'automation_rule_fk_1',
          columns: ['sensorTriggerId'],
          referenceTable: 'rule_sensor_trigger_model',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'automation_rule_fk_2',
          columns: ['manualTaskId'],
          referenceTable: 'rule_manual_task_model',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'automation_rule_fk_3',
          columns: ['timerId'],
          referenceTable: 'rule_timer_model',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'automation_rule_fk_4',
          columns: ['scheduleId'],
          referenceTable: 'rule_schedule_model',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'automation_rule_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'automation_task_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'manualTaskId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'automation_sensor_trigger_id_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'sensorTriggerId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'automation_timer_id_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'timerId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'automation_schedule_id_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'scheduleId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'b_model',
      dartName: 'BModel',
      schema: 'public',
      module: 'synclinkiotapp',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'b_model_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'b_model_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'b_model_name_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'name',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'data_feature',
      dartName: 'DataFeature',
      schema: 'public',
      module: 'synclinkiotapp',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'data_feature_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'time',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'deviceId',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
          columnDefault: '\'\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'featureValue',
          columnType: _i2.ColumnType.json,
          isNullable: false,
          dartType: 'List<protocol:FeatureValue?>',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'data_feature_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'data_point_time_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'time',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'device',
      dartName: 'Device',
      schema: 'public',
      module: 'synclinkiotapp',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'device_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'displayName',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'sn',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'chipId',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'status',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'pending\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'authUserId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'parentDeviceId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'groupId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'areaId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'productId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'features',
          columnType: _i2.ColumnType.json,
          isNullable: false,
          dartType: 'List<protocol:DeviceFeatureName?>',
        ),
        _i2.ColumnDefinition(
          name: 'lastSeenAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'device_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'device_fk_1',
          columns: ['parentDeviceId'],
          referenceTable: 'device',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'device_fk_2',
          columns: ['groupId'],
          referenceTable: 'group',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'device_fk_3',
          columns: ['areaId'],
          referenceTable: 'area',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'device_fk_4',
          columns: ['productId'],
          referenceTable: 'product',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'device_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'device_sn_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'sn',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'device_chip_id_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'chipId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'device_feature_name',
      dartName: 'DeviceFeatureName',
      schema: 'public',
      module: 'synclinkiotapp',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'device_feature_name_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'unit',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'type',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'label',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'featureType',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:DeviceFeatureType',
        ),
        _i2.ColumnDefinition(
          name: 'min',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'max',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
          columnDefault: '1000',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'device_feature_name_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'device_feature_name_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'name',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'device_share',
      dartName: 'DeviceShare',
      schema: 'public',
      module: 'synclinkiotapp',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'device_share_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'ownerIdId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'receiverIdId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'deviceId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'accessLevel',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'editor\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'device_share_fk_0',
          columns: ['ownerIdId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'device_share_fk_1',
          columns: ['receiverIdId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'device_share_fk_2',
          columns: ['deviceId'],
          referenceTable: 'device',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'device_share_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'device_telemetry',
      dartName: 'DeviceTelemetry',
      schema: 'public',
      module: 'synclinkiotapp',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'device_telemetry_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'deviceId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'featureName',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'value',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'device_telemetry_fk_0',
          columns: ['deviceId'],
          referenceTable: 'device',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'device_telemetry_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'device_telemetry_range_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'deviceId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'featureName',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'gemini_ai_models',
      dartName: 'GeminiAiModel',
      schema: 'public',
      module: 'synclinkiotapp',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'gemini_ai_models_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'author',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'authUserId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'text',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'date',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'ingredients',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'gemini_ai_models_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'gemini_ai_models_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'group',
      dartName: 'Group',
      schema: 'public',
      module: 'synclinkiotapp',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'group_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'description',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'authUserId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'group_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'group_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'group_name_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'name',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'group_member',
      dartName: 'GroupMember',
      schema: 'public',
      module: 'synclinkiotapp',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'group_member_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'groupId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'authUserId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'role',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'member\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'group_member_fk_0',
          columns: ['groupId'],
          referenceTable: 'group',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'group_member_fk_1',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'group_member_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'group_member_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'groupId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'invitation',
      dartName: 'Invitation',
      schema: 'public',
      module: 'synclinkiotapp',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'invitation_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'token',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'issuerId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'groupId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'role',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'member\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'expiresAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'isUsed',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'invitation_fk_0',
          columns: ['issuerId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'invitation_fk_1',
          columns: ['groupId'],
          referenceTable: 'group',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'invitation_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'mqtt_transport',
      dartName: 'MqttTransport',
      schema: 'public',
      module: 'synclinkiotapp',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'mqtt_transport_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'topic',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'cmd',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'headers',
          columnType: _i2.ColumnType.json,
          isNullable: false,
          dartType: 'protocol:MqttMessageHeaders',
        ),
        _i2.ColumnDefinition(
          name: 'payload',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'mqtt_transport_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'my_profile_model',
      dartName: 'ProfileModel',
      schema: 'public',
      module: 'synclinkiotapp',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'my_profile_model_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'account',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'address',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'phone',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'authUserId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'my_profile_model_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'my_profile_model_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'profile_auth_user_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'product',
      dartName: 'Product',
      schema: 'public',
      module: 'synclinkiotapp',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'product_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'model',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'description',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'iconUrl',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'defaultFeatures',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'List<protocol:DeviceFeatureName>?',
        ),
        _i2.ColumnDefinition(
          name: 'isUsed',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'product_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'product_id_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'model',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'name',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'rule_manual_task_model',
      dartName: 'RuleManualTaskModel',
      schema: 'public',
      module: 'synclinkiotapp',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'rule_manual_task_model_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'relayOptions',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'List<protocol:SensorTriggerOption>?',
        ),
        _i2.ColumnDefinition(
          name: 'duration',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'ramps',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'rule_manual_task_model_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'rule_schedule_model',
      dartName: 'RuleScheduleModel',
      schema: 'public',
      module: 'synclinkiotapp',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'rule_schedule_model_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'relayOptions',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'List<protocol:SensorTriggerOption>?',
        ),
        _i2.ColumnDefinition(
          name: 'weekendOptions',
          columnType: _i2.ColumnType.json,
          isNullable: false,
          dartType: 'List<protocol:ScheduleTimer>',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'rule_schedule_model_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'rule_sensor_trigger_model',
      dartName: 'RuleSensorTriggerModel',
      schema: 'public',
      module: 'synclinkiotapp',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault:
              'nextval(\'rule_sensor_trigger_model_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'sensorOptions',
          columnType: _i2.ColumnType.json,
          isNullable: false,
          dartType: 'protocol:SensorTriggerOption',
        ),
        _i2.ColumnDefinition(
          name: 'aboveOp',
          columnType: _i2.ColumnType.json,
          isNullable: false,
          dartType: 'protocol:ThresholdOperatorOption',
        ),
        _i2.ColumnDefinition(
          name: 'aboveThreshold',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _i2.ColumnDefinition(
          name: 'aboveThresholdMin',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _i2.ColumnDefinition(
          name: 'aboveThresholdMax',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _i2.ColumnDefinition(
          name: 'aboveRelayOptions',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'List<protocol:SensorTriggerOption>?',
        ),
        _i2.ColumnDefinition(
          name: 'underOp',
          columnType: _i2.ColumnType.json,
          isNullable: false,
          dartType: 'protocol:ThresholdOperatorOption',
        ),
        _i2.ColumnDefinition(
          name: 'underThreshold',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _i2.ColumnDefinition(
          name: 'underThresholdMin',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _i2.ColumnDefinition(
          name: 'underThresholdMax',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _i2.ColumnDefinition(
          name: 'underRelayOptions',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'List<protocol:SensorTriggerOption>?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'rule_sensor_trigger_model_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'rule_timer_model',
      dartName: 'RuleTimerModel',
      schema: 'public',
      module: 'synclinkiotapp',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'rule_timer_model_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'relayOptions',
          columnType: _i2.ColumnType.json,
          isNullable: true,
          dartType: 'List<protocol:SensorTriggerOption>?',
        ),
        _i2.ColumnDefinition(
          name: 'startTime',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'stopTime',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'duration',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'interval',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'frequency',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'rule_timer_model_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'stored_file',
      dartName: 'StoredFile',
      schema: 'public',
      module: 'synclinkiotapp',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'stored_file_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'filename',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'contentType',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'storagePath',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'sizeBytes',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'uploadedById',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'roomId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'stored_file_fk_0',
          columns: ['uploadedById'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'stored_file_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'stored_file_room_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'stream_room',
      dartName: 'StreamRoom',
      schema: 'public',
      module: 'synclinkiotapp',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'stream_room_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'secretKey',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'creatorId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'stream_room_fk_0',
          columns: ['creatorId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'stream_room_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'stream_room_secret_key_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'secretKey',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'stream_room_member',
      dartName: 'StreamRoomMember',
      schema: 'public',
      module: 'synclinkiotapp',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'stream_room_member_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'roomId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'memberId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'status',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'active\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'joinedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'stream_room_member_fk_0',
          columns: ['roomId'],
          referenceTable: 'stream_room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'stream_room_member_fk_1',
          columns: ['memberId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'stream_room_member_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'stream_room_member_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'memberId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'stream_room_message',
      dartName: 'StreamRoomMessage',
      schema: 'public',
      module: 'synclinkiotapp',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'stream_room_message_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'roomId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'senderId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'content',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'fileId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'stream_room_message_fk_0',
          columns: ['roomId'],
          referenceTable: 'stream_room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'stream_room_message_fk_1',
          columns: ['senderId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'stream_room_message_fk_2',
          columns: ['fileId'],
          referenceTable: 'stored_file',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'stream_room_message_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'stream_room_message_room_created_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'subscription',
      dartName: 'Subscription',
      schema: 'public',
      module: 'synclinkiotapp',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'subscription_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'planId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'authUserId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'startDate',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'endDate',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'status',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'extraPointCount',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'subscription_fk_0',
          columns: ['planId'],
          referenceTable: 'subscription_plan',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'subscription_fk_1',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'subscription_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'subscription_plan',
      dartName: 'SubscriptionPlan',
      schema: 'public',
      module: 'synclinkiotapp',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'subscription_plan_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'maxMembers',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'basePointLimit',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'extraPointPrice',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _i2.ColumnDefinition(
          name: 'features',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'subscription_plan_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'subscription_plan_name_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'name',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    ..._i3.Protocol.targetTableDefinitions,
    ..._i4.Protocol.targetTableDefinitions,
    ..._i2.Protocol.targetTableDefinitions,
  ];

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

    if (t == _i5.AccessLevel) {
      return _i5.AccessLevel.fromJson(data) as T;
    }
    if (t == _i6.Area) {
      return _i6.Area.fromJson(data) as T;
    }
    if (t == _i7.CacheValue) {
      return _i7.CacheValue.fromJson(data) as T;
    }
    if (t == _i8.Device) {
      return _i8.Device.fromJson(data) as T;
    }
    if (t == _i9.DeviceActivationResponse) {
      return _i9.DeviceActivationResponse.fromJson(data) as T;
    }
    if (t == _i10.DeviceFeatureType) {
      return _i10.DeviceFeatureType.fromJson(data) as T;
    }
    if (t == _i11.DeviceFeatureName) {
      return _i11.DeviceFeatureName.fromJson(data) as T;
    }
    if (t == _i12.DeviceShare) {
      return _i12.DeviceShare.fromJson(data) as T;
    }
    if (t == _i13.DeviceTelemetry) {
      return _i13.DeviceTelemetry.fromJson(data) as T;
    }
    if (t == _i14.PairingTokenPayload) {
      return _i14.PairingTokenPayload.fromJson(data) as T;
    }
    if (t == _i15.RelayAction) {
      return _i15.RelayAction.fromJson(data) as T;
    }
    if (t == _i16.RelayMode) {
      return _i16.RelayMode.fromJson(data) as T;
    }
    if (t == _i17.StoredFile) {
      return _i17.StoredFile.fromJson(data) as T;
    }
    if (t == _i18.GeminiAiModel) {
      return _i18.GeminiAiModel.fromJson(data) as T;
    }
    if (t == _i19.Group) {
      return _i19.Group.fromJson(data) as T;
    }
    if (t == _i20.GroupMember) {
      return _i20.GroupMember.fromJson(data) as T;
    }
    if (t == _i21.FeatureValue) {
      return _i21.FeatureValue.fromJson(data) as T;
    }
    if (t == _i22.FieldInputType) {
      return _i22.FieldInputType.fromJson(data) as T;
    }
    if (t == _i23.OperationMode) {
      return _i23.OperationMode.fromJson(data) as T;
    }
    if (t == _i24.SMTP) {
      return _i24.SMTP.fromJson(data) as T;
    }
    if (t == _i25.StatusType) {
      return _i25.StatusType.fromJson(data) as T;
    }
    if (t == _i26.DataFeature) {
      return _i26.DataFeature.fromJson(data) as T;
    }
    if (t == _i27.Invitation) {
      return _i27.Invitation.fromJson(data) as T;
    }
    if (t == _i28.MqttMessageHeaders) {
      return _i28.MqttMessageHeaders.fromJson(data) as T;
    }
    if (t == _i29.MqttTransport) {
      return _i29.MqttTransport.fromJson(data) as T;
    }
    if (t == _i30.Product) {
      return _i30.Product.fromJson(data) as T;
    }
    if (t == _i31.RuleCallPayload) {
      return _i31.RuleCallPayload.fromJson(data) as T;
    }
    if (t == _i32.AutomationRule) {
      return _i32.AutomationRule.fromJson(data) as T;
    }
    if (t == _i33.StringHolder) {
      return _i33.StringHolder.fromJson(data) as T;
    }
    if (t == _i34.RuleType) {
      return _i34.RuleType.fromJson(data) as T;
    }
    if (t == _i35.RuleScheduleModel) {
      return _i35.RuleScheduleModel.fromJson(data) as T;
    }
    if (t == _i36.ScheduleTimer) {
      return _i36.ScheduleTimer.fromJson(data) as T;
    }
    if (t == _i37.Weekend) {
      return _i37.Weekend.fromJson(data) as T;
    }
    if (t == _i38.WeekendOperatorOption) {
      return _i38.WeekendOperatorOption.fromJson(data) as T;
    }
    if (t == _i39.RuleSensorTriggerModel) {
      return _i39.RuleSensorTriggerModel.fromJson(data) as T;
    }
    if (t == _i40.SensorTriggerOption) {
      return _i40.SensorTriggerOption.fromJson(data) as T;
    }
    if (t == _i41.ThresholdOperatorOption) {
      return _i41.ThresholdOperatorOption.fromJson(data) as T;
    }
    if (t == _i42.RuleManualTaskModel) {
      return _i42.RuleManualTaskModel.fromJson(data) as T;
    }
    if (t == _i43.ThresholdOperator) {
      return _i43.ThresholdOperator.fromJson(data) as T;
    }
    if (t == _i44.RuleTimerModel) {
      return _i44.RuleTimerModel.fromJson(data) as T;
    }
    if (t == _i45.ActiveServicePoint) {
      return _i45.ActiveServicePoint.fromJson(data) as T;
    }
    if (t == _i46.Subscription) {
      return _i46.Subscription.fromJson(data) as T;
    }
    if (t == _i47.SubscriptionPlan) {
      return _i47.SubscriptionPlan.fromJson(data) as T;
    }
    if (t == _i48.ProfileModel) {
      return _i48.ProfileModel.fromJson(data) as T;
    }
    if (t == _i49.RestPasswordModel) {
      return _i49.RestPasswordModel.fromJson(data) as T;
    }
    if (t == _i50.ThemeModel) {
      return _i50.ThemeModel.fromJson(data) as T;
    }
    if (t == _i51.StreamRoom) {
      return _i51.StreamRoom.fromJson(data) as T;
    }
    if (t == _i52.StreamRoomMember) {
      return _i52.StreamRoomMember.fromJson(data) as T;
    }
    if (t == _i53.StreamRoomMessage) {
      return _i53.StreamRoomMessage.fromJson(data) as T;
    }
    if (t == _i54.UserStreamEvent) {
      return _i54.UserStreamEvent.fromJson(data) as T;
    }
    if (t == _i55.UserRole) {
      return _i55.UserRole.fromJson(data) as T;
    }
    if (t == _i56.AModel) {
      return _i56.AModel.fromJson(data) as T;
    }
    if (t == _i57.BModel) {
      return _i57.BModel.fromJson(data) as T;
    }
    if (t == _i1.getType<_i5.AccessLevel?>()) {
      return (data != null ? _i5.AccessLevel.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.Area?>()) {
      return (data != null ? _i6.Area.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.CacheValue?>()) {
      return (data != null ? _i7.CacheValue.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.Device?>()) {
      return (data != null ? _i8.Device.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.DeviceActivationResponse?>()) {
      return (data != null ? _i9.DeviceActivationResponse.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i10.DeviceFeatureType?>()) {
      return (data != null ? _i10.DeviceFeatureType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i11.DeviceFeatureName?>()) {
      return (data != null ? _i11.DeviceFeatureName.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i12.DeviceShare?>()) {
      return (data != null ? _i12.DeviceShare.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i13.DeviceTelemetry?>()) {
      return (data != null ? _i13.DeviceTelemetry.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i14.PairingTokenPayload?>()) {
      return (data != null ? _i14.PairingTokenPayload.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i15.RelayAction?>()) {
      return (data != null ? _i15.RelayAction.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i16.RelayMode?>()) {
      return (data != null ? _i16.RelayMode.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i17.StoredFile?>()) {
      return (data != null ? _i17.StoredFile.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i18.GeminiAiModel?>()) {
      return (data != null ? _i18.GeminiAiModel.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i19.Group?>()) {
      return (data != null ? _i19.Group.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i20.GroupMember?>()) {
      return (data != null ? _i20.GroupMember.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i21.FeatureValue?>()) {
      return (data != null ? _i21.FeatureValue.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i22.FieldInputType?>()) {
      return (data != null ? _i22.FieldInputType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i23.OperationMode?>()) {
      return (data != null ? _i23.OperationMode.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i24.SMTP?>()) {
      return (data != null ? _i24.SMTP.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i25.StatusType?>()) {
      return (data != null ? _i25.StatusType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i26.DataFeature?>()) {
      return (data != null ? _i26.DataFeature.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i27.Invitation?>()) {
      return (data != null ? _i27.Invitation.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i28.MqttMessageHeaders?>()) {
      return (data != null ? _i28.MqttMessageHeaders.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i29.MqttTransport?>()) {
      return (data != null ? _i29.MqttTransport.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i30.Product?>()) {
      return (data != null ? _i30.Product.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i31.RuleCallPayload?>()) {
      return (data != null ? _i31.RuleCallPayload.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i32.AutomationRule?>()) {
      return (data != null ? _i32.AutomationRule.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i33.StringHolder?>()) {
      return (data != null ? _i33.StringHolder.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i34.RuleType?>()) {
      return (data != null ? _i34.RuleType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i35.RuleScheduleModel?>()) {
      return (data != null ? _i35.RuleScheduleModel.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i36.ScheduleTimer?>()) {
      return (data != null ? _i36.ScheduleTimer.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i37.Weekend?>()) {
      return (data != null ? _i37.Weekend.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i38.WeekendOperatorOption?>()) {
      return (data != null ? _i38.WeekendOperatorOption.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i39.RuleSensorTriggerModel?>()) {
      return (data != null ? _i39.RuleSensorTriggerModel.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i40.SensorTriggerOption?>()) {
      return (data != null ? _i40.SensorTriggerOption.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i41.ThresholdOperatorOption?>()) {
      return (data != null ? _i41.ThresholdOperatorOption.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i42.RuleManualTaskModel?>()) {
      return (data != null ? _i42.RuleManualTaskModel.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i43.ThresholdOperator?>()) {
      return (data != null ? _i43.ThresholdOperator.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i44.RuleTimerModel?>()) {
      return (data != null ? _i44.RuleTimerModel.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i45.ActiveServicePoint?>()) {
      return (data != null ? _i45.ActiveServicePoint.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i46.Subscription?>()) {
      return (data != null ? _i46.Subscription.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i47.SubscriptionPlan?>()) {
      return (data != null ? _i47.SubscriptionPlan.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i48.ProfileModel?>()) {
      return (data != null ? _i48.ProfileModel.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i49.RestPasswordModel?>()) {
      return (data != null ? _i49.RestPasswordModel.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i50.ThemeModel?>()) {
      return (data != null ? _i50.ThemeModel.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i51.StreamRoom?>()) {
      return (data != null ? _i51.StreamRoom.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i52.StreamRoomMember?>()) {
      return (data != null ? _i52.StreamRoomMember.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i53.StreamRoomMessage?>()) {
      return (data != null ? _i53.StreamRoomMessage.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i54.UserStreamEvent?>()) {
      return (data != null ? _i54.UserStreamEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i55.UserRole?>()) {
      return (data != null ? _i55.UserRole.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i56.AModel?>()) {
      return (data != null ? _i56.AModel.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i57.BModel?>()) {
      return (data != null ? _i57.BModel.fromJson(data) : null) as T;
    }
    if (t == List<_i11.DeviceFeatureName?>) {
      return (data as List)
              .map((e) => deserialize<_i11.DeviceFeatureName?>(e))
              .toList()
          as T;
    }
    if (t == List<_i6.Area>) {
      return (data as List).map((e) => deserialize<_i6.Area>(e)).toList() as T;
    }
    if (t == _i1.getType<List<_i6.Area>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<_i6.Area>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_i21.FeatureValue?>) {
      return (data as List)
              .map((e) => deserialize<_i21.FeatureValue?>(e))
              .toList()
          as T;
    }
    if (t == List<_i11.DeviceFeatureName>) {
      return (data as List)
              .map((e) => deserialize<_i11.DeviceFeatureName>(e))
              .toList()
          as T;
    }
    if (t == _i1.getType<List<_i11.DeviceFeatureName>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_i11.DeviceFeatureName>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_i40.SensorTriggerOption>) {
      return (data as List)
              .map((e) => deserialize<_i40.SensorTriggerOption>(e))
              .toList()
          as T;
    }
    if (t == _i1.getType<List<_i40.SensorTriggerOption>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_i40.SensorTriggerOption>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_i36.ScheduleTimer>) {
      return (data as List)
              .map((e) => deserialize<_i36.ScheduleTimer>(e))
              .toList()
          as T;
    }
    if (t == List<_i58.Device>) {
      return (data as List).map((e) => deserialize<_i58.Device>(e)).toList()
          as T;
    }
    if (t == _i1.getType<List<_i58.Device>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<_i58.Device>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_i59.ActiveServicePoint>) {
      return (data as List)
              .map((e) => deserialize<_i59.ActiveServicePoint>(e))
              .toList()
          as T;
    }
    if (t == List<_i60.DeviceFeatureName>) {
      return (data as List)
              .map((e) => deserialize<_i60.DeviceFeatureName>(e))
              .toList()
          as T;
    }
    if (t == _i1.getType<List<_i60.DeviceFeatureName>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_i60.DeviceFeatureName>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_i61.GeminiAiModel>) {
      return (data as List)
              .map((e) => deserialize<_i61.GeminiAiModel>(e))
              .toList()
          as T;
    }
    if (t == _i1.getType<List<_i61.GeminiAiModel>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_i61.GeminiAiModel>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_i62.Group>) {
      return (data as List).map((e) => deserialize<_i62.Group>(e)).toList()
          as T;
    }
    if (t == _i1.getType<List<_i62.Group>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<_i62.Group>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_i63.GroupMember>) {
      return (data as List)
              .map((e) => deserialize<_i63.GroupMember>(e))
              .toList()
          as T;
    }
    if (t == _i1.getType<List<_i63.GroupMember>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_i63.GroupMember>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_i64.DataFeature>) {
      return (data as List)
              .map((e) => deserialize<_i64.DataFeature>(e))
              .toList()
          as T;
    }
    if (t == _i1.getType<List<_i64.DataFeature>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_i64.DataFeature>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_i65.Product>) {
      return (data as List).map((e) => deserialize<_i65.Product>(e)).toList()
          as T;
    }
    if (t == List<_i66.AutomationRule>) {
      return (data as List)
              .map((e) => deserialize<_i66.AutomationRule>(e))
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
    if (t == List<_i67.StreamRoomMessage>) {
      return (data as List)
              .map((e) => deserialize<_i67.StreamRoomMessage>(e))
              .toList()
          as T;
    }
    try {
      return _i3.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i4.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i2.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i5.AccessLevel => 'AccessLevel',
      _i6.Area => 'Area',
      _i7.CacheValue => 'CacheValue',
      _i8.Device => 'Device',
      _i9.DeviceActivationResponse => 'DeviceActivationResponse',
      _i10.DeviceFeatureType => 'DeviceFeatureType',
      _i11.DeviceFeatureName => 'DeviceFeatureName',
      _i12.DeviceShare => 'DeviceShare',
      _i13.DeviceTelemetry => 'DeviceTelemetry',
      _i14.PairingTokenPayload => 'PairingTokenPayload',
      _i15.RelayAction => 'RelayAction',
      _i16.RelayMode => 'RelayMode',
      _i17.StoredFile => 'StoredFile',
      _i18.GeminiAiModel => 'GeminiAiModel',
      _i19.Group => 'Group',
      _i20.GroupMember => 'GroupMember',
      _i21.FeatureValue => 'FeatureValue',
      _i22.FieldInputType => 'FieldInputType',
      _i23.OperationMode => 'OperationMode',
      _i24.SMTP => 'SMTP',
      _i25.StatusType => 'StatusType',
      _i26.DataFeature => 'DataFeature',
      _i27.Invitation => 'Invitation',
      _i28.MqttMessageHeaders => 'MqttMessageHeaders',
      _i29.MqttTransport => 'MqttTransport',
      _i30.Product => 'Product',
      _i31.RuleCallPayload => 'RuleCallPayload',
      _i32.AutomationRule => 'AutomationRule',
      _i33.StringHolder => 'StringHolder',
      _i34.RuleType => 'RuleType',
      _i35.RuleScheduleModel => 'RuleScheduleModel',
      _i36.ScheduleTimer => 'ScheduleTimer',
      _i37.Weekend => 'Weekend',
      _i38.WeekendOperatorOption => 'WeekendOperatorOption',
      _i39.RuleSensorTriggerModel => 'RuleSensorTriggerModel',
      _i40.SensorTriggerOption => 'SensorTriggerOption',
      _i41.ThresholdOperatorOption => 'ThresholdOperatorOption',
      _i42.RuleManualTaskModel => 'RuleManualTaskModel',
      _i43.ThresholdOperator => 'ThresholdOperator',
      _i44.RuleTimerModel => 'RuleTimerModel',
      _i45.ActiveServicePoint => 'ActiveServicePoint',
      _i46.Subscription => 'Subscription',
      _i47.SubscriptionPlan => 'SubscriptionPlan',
      _i48.ProfileModel => 'ProfileModel',
      _i49.RestPasswordModel => 'RestPasswordModel',
      _i50.ThemeModel => 'ThemeModel',
      _i51.StreamRoom => 'StreamRoom',
      _i52.StreamRoomMember => 'StreamRoomMember',
      _i53.StreamRoomMessage => 'StreamRoomMessage',
      _i54.UserStreamEvent => 'UserStreamEvent',
      _i55.UserRole => 'UserRole',
      _i56.AModel => 'AModel',
      _i57.BModel => 'BModel',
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
      case _i5.AccessLevel():
        return 'AccessLevel';
      case _i6.Area():
        return 'Area';
      case _i7.CacheValue():
        return 'CacheValue';
      case _i8.Device():
        return 'Device';
      case _i9.DeviceActivationResponse():
        return 'DeviceActivationResponse';
      case _i10.DeviceFeatureType():
        return 'DeviceFeatureType';
      case _i11.DeviceFeatureName():
        return 'DeviceFeatureName';
      case _i12.DeviceShare():
        return 'DeviceShare';
      case _i13.DeviceTelemetry():
        return 'DeviceTelemetry';
      case _i14.PairingTokenPayload():
        return 'PairingTokenPayload';
      case _i15.RelayAction():
        return 'RelayAction';
      case _i16.RelayMode():
        return 'RelayMode';
      case _i17.StoredFile():
        return 'StoredFile';
      case _i18.GeminiAiModel():
        return 'GeminiAiModel';
      case _i19.Group():
        return 'Group';
      case _i20.GroupMember():
        return 'GroupMember';
      case _i21.FeatureValue():
        return 'FeatureValue';
      case _i22.FieldInputType():
        return 'FieldInputType';
      case _i23.OperationMode():
        return 'OperationMode';
      case _i24.SMTP():
        return 'SMTP';
      case _i25.StatusType():
        return 'StatusType';
      case _i26.DataFeature():
        return 'DataFeature';
      case _i27.Invitation():
        return 'Invitation';
      case _i28.MqttMessageHeaders():
        return 'MqttMessageHeaders';
      case _i29.MqttTransport():
        return 'MqttTransport';
      case _i30.Product():
        return 'Product';
      case _i31.RuleCallPayload():
        return 'RuleCallPayload';
      case _i32.AutomationRule():
        return 'AutomationRule';
      case _i33.StringHolder():
        return 'StringHolder';
      case _i34.RuleType():
        return 'RuleType';
      case _i35.RuleScheduleModel():
        return 'RuleScheduleModel';
      case _i36.ScheduleTimer():
        return 'ScheduleTimer';
      case _i37.Weekend():
        return 'Weekend';
      case _i38.WeekendOperatorOption():
        return 'WeekendOperatorOption';
      case _i39.RuleSensorTriggerModel():
        return 'RuleSensorTriggerModel';
      case _i40.SensorTriggerOption():
        return 'SensorTriggerOption';
      case _i41.ThresholdOperatorOption():
        return 'ThresholdOperatorOption';
      case _i42.RuleManualTaskModel():
        return 'RuleManualTaskModel';
      case _i43.ThresholdOperator():
        return 'ThresholdOperator';
      case _i44.RuleTimerModel():
        return 'RuleTimerModel';
      case _i45.ActiveServicePoint():
        return 'ActiveServicePoint';
      case _i46.Subscription():
        return 'Subscription';
      case _i47.SubscriptionPlan():
        return 'SubscriptionPlan';
      case _i48.ProfileModel():
        return 'ProfileModel';
      case _i49.RestPasswordModel():
        return 'RestPasswordModel';
      case _i50.ThemeModel():
        return 'ThemeModel';
      case _i51.StreamRoom():
        return 'StreamRoom';
      case _i52.StreamRoomMember():
        return 'StreamRoomMember';
      case _i53.StreamRoomMessage():
        return 'StreamRoomMessage';
      case _i54.UserStreamEvent():
        return 'UserStreamEvent';
      case _i55.UserRole():
        return 'UserRole';
      case _i56.AModel():
        return 'AModel';
      case _i57.BModel():
        return 'BModel';
    }
    className = _i2.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod.$className';
    }
    className = _i3.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_idp.$className';
    }
    className = _i4.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_core.$className';
    }
    if (data is List<_i59.ActiveServicePoint>) {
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
      return deserialize<_i5.AccessLevel>(data['data']);
    }
    if (dataClassName == 'Area') {
      return deserialize<_i6.Area>(data['data']);
    }
    if (dataClassName == 'CacheValue') {
      return deserialize<_i7.CacheValue>(data['data']);
    }
    if (dataClassName == 'Device') {
      return deserialize<_i8.Device>(data['data']);
    }
    if (dataClassName == 'DeviceActivationResponse') {
      return deserialize<_i9.DeviceActivationResponse>(data['data']);
    }
    if (dataClassName == 'DeviceFeatureType') {
      return deserialize<_i10.DeviceFeatureType>(data['data']);
    }
    if (dataClassName == 'DeviceFeatureName') {
      return deserialize<_i11.DeviceFeatureName>(data['data']);
    }
    if (dataClassName == 'DeviceShare') {
      return deserialize<_i12.DeviceShare>(data['data']);
    }
    if (dataClassName == 'DeviceTelemetry') {
      return deserialize<_i13.DeviceTelemetry>(data['data']);
    }
    if (dataClassName == 'PairingTokenPayload') {
      return deserialize<_i14.PairingTokenPayload>(data['data']);
    }
    if (dataClassName == 'RelayAction') {
      return deserialize<_i15.RelayAction>(data['data']);
    }
    if (dataClassName == 'RelayMode') {
      return deserialize<_i16.RelayMode>(data['data']);
    }
    if (dataClassName == 'StoredFile') {
      return deserialize<_i17.StoredFile>(data['data']);
    }
    if (dataClassName == 'GeminiAiModel') {
      return deserialize<_i18.GeminiAiModel>(data['data']);
    }
    if (dataClassName == 'Group') {
      return deserialize<_i19.Group>(data['data']);
    }
    if (dataClassName == 'GroupMember') {
      return deserialize<_i20.GroupMember>(data['data']);
    }
    if (dataClassName == 'FeatureValue') {
      return deserialize<_i21.FeatureValue>(data['data']);
    }
    if (dataClassName == 'FieldInputType') {
      return deserialize<_i22.FieldInputType>(data['data']);
    }
    if (dataClassName == 'OperationMode') {
      return deserialize<_i23.OperationMode>(data['data']);
    }
    if (dataClassName == 'SMTP') {
      return deserialize<_i24.SMTP>(data['data']);
    }
    if (dataClassName == 'StatusType') {
      return deserialize<_i25.StatusType>(data['data']);
    }
    if (dataClassName == 'DataFeature') {
      return deserialize<_i26.DataFeature>(data['data']);
    }
    if (dataClassName == 'Invitation') {
      return deserialize<_i27.Invitation>(data['data']);
    }
    if (dataClassName == 'MqttMessageHeaders') {
      return deserialize<_i28.MqttMessageHeaders>(data['data']);
    }
    if (dataClassName == 'MqttTransport') {
      return deserialize<_i29.MqttTransport>(data['data']);
    }
    if (dataClassName == 'Product') {
      return deserialize<_i30.Product>(data['data']);
    }
    if (dataClassName == 'RuleCallPayload') {
      return deserialize<_i31.RuleCallPayload>(data['data']);
    }
    if (dataClassName == 'AutomationRule') {
      return deserialize<_i32.AutomationRule>(data['data']);
    }
    if (dataClassName == 'StringHolder') {
      return deserialize<_i33.StringHolder>(data['data']);
    }
    if (dataClassName == 'RuleType') {
      return deserialize<_i34.RuleType>(data['data']);
    }
    if (dataClassName == 'RuleScheduleModel') {
      return deserialize<_i35.RuleScheduleModel>(data['data']);
    }
    if (dataClassName == 'ScheduleTimer') {
      return deserialize<_i36.ScheduleTimer>(data['data']);
    }
    if (dataClassName == 'Weekend') {
      return deserialize<_i37.Weekend>(data['data']);
    }
    if (dataClassName == 'WeekendOperatorOption') {
      return deserialize<_i38.WeekendOperatorOption>(data['data']);
    }
    if (dataClassName == 'RuleSensorTriggerModel') {
      return deserialize<_i39.RuleSensorTriggerModel>(data['data']);
    }
    if (dataClassName == 'SensorTriggerOption') {
      return deserialize<_i40.SensorTriggerOption>(data['data']);
    }
    if (dataClassName == 'ThresholdOperatorOption') {
      return deserialize<_i41.ThresholdOperatorOption>(data['data']);
    }
    if (dataClassName == 'RuleManualTaskModel') {
      return deserialize<_i42.RuleManualTaskModel>(data['data']);
    }
    if (dataClassName == 'ThresholdOperator') {
      return deserialize<_i43.ThresholdOperator>(data['data']);
    }
    if (dataClassName == 'RuleTimerModel') {
      return deserialize<_i44.RuleTimerModel>(data['data']);
    }
    if (dataClassName == 'ActiveServicePoint') {
      return deserialize<_i45.ActiveServicePoint>(data['data']);
    }
    if (dataClassName == 'Subscription') {
      return deserialize<_i46.Subscription>(data['data']);
    }
    if (dataClassName == 'SubscriptionPlan') {
      return deserialize<_i47.SubscriptionPlan>(data['data']);
    }
    if (dataClassName == 'ProfileModel') {
      return deserialize<_i48.ProfileModel>(data['data']);
    }
    if (dataClassName == 'RestPasswordModel') {
      return deserialize<_i49.RestPasswordModel>(data['data']);
    }
    if (dataClassName == 'ThemeModel') {
      return deserialize<_i50.ThemeModel>(data['data']);
    }
    if (dataClassName == 'StreamRoom') {
      return deserialize<_i51.StreamRoom>(data['data']);
    }
    if (dataClassName == 'StreamRoomMember') {
      return deserialize<_i52.StreamRoomMember>(data['data']);
    }
    if (dataClassName == 'StreamRoomMessage') {
      return deserialize<_i53.StreamRoomMessage>(data['data']);
    }
    if (dataClassName == 'UserStreamEvent') {
      return deserialize<_i54.UserStreamEvent>(data['data']);
    }
    if (dataClassName == 'UserRole') {
      return deserialize<_i55.UserRole>(data['data']);
    }
    if (dataClassName == 'AModel') {
      return deserialize<_i56.AModel>(data['data']);
    }
    if (dataClassName == 'BModel') {
      return deserialize<_i57.BModel>(data['data']);
    }
    if (dataClassName.startsWith('serverpod.')) {
      data['className'] = dataClassName.substring(10);
      return _i2.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _i3.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _i4.Protocol().deserializeByClassName(data);
    }
    if (dataClassName == 'List<ActiveServicePoint>') {
      return deserialize<List<_i59.ActiveServicePoint>>(data['data']);
    }
    return super.deserializeByClassName(data);
  }

  @override
  _i1.Table? getTableForType(Type t) {
    {
      var table = _i3.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _i4.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _i2.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _i6.Area:
        return _i6.Area.t;
      case _i8.Device:
        return _i8.Device.t;
      case _i11.DeviceFeatureName:
        return _i11.DeviceFeatureName.t;
      case _i12.DeviceShare:
        return _i12.DeviceShare.t;
      case _i13.DeviceTelemetry:
        return _i13.DeviceTelemetry.t;
      case _i17.StoredFile:
        return _i17.StoredFile.t;
      case _i18.GeminiAiModel:
        return _i18.GeminiAiModel.t;
      case _i19.Group:
        return _i19.Group.t;
      case _i20.GroupMember:
        return _i20.GroupMember.t;
      case _i26.DataFeature:
        return _i26.DataFeature.t;
      case _i27.Invitation:
        return _i27.Invitation.t;
      case _i29.MqttTransport:
        return _i29.MqttTransport.t;
      case _i30.Product:
        return _i30.Product.t;
      case _i32.AutomationRule:
        return _i32.AutomationRule.t;
      case _i35.RuleScheduleModel:
        return _i35.RuleScheduleModel.t;
      case _i39.RuleSensorTriggerModel:
        return _i39.RuleSensorTriggerModel.t;
      case _i42.RuleManualTaskModel:
        return _i42.RuleManualTaskModel.t;
      case _i44.RuleTimerModel:
        return _i44.RuleTimerModel.t;
      case _i45.ActiveServicePoint:
        return _i45.ActiveServicePoint.t;
      case _i46.Subscription:
        return _i46.Subscription.t;
      case _i47.SubscriptionPlan:
        return _i47.SubscriptionPlan.t;
      case _i48.ProfileModel:
        return _i48.ProfileModel.t;
      case _i51.StreamRoom:
        return _i51.StreamRoom.t;
      case _i52.StreamRoomMember:
        return _i52.StreamRoomMember.t;
      case _i53.StreamRoomMessage:
        return _i53.StreamRoomMessage.t;
      case _i56.AModel:
        return _i56.AModel.t;
      case _i57.BModel:
        return _i57.BModel.t;
    }
    return null;
  }

  @override
  List<_i2.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  String getModuleName() => 'synclinkiotapp';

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
      return _i3.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _i4.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
