/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _i1;
import '../../models/rule/rule_type.dart' as _i2;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _i3;
import '../../models/rule/sensor_trigger/sensor_trigger_model.dart' as _i4;
import '../../models/rule/tasks/rule_task_model.dart' as _i5;
import '../../models/rule/timers/rule_time_model.dart' as _i6;
import '../../models/rule/schedules/rule_schedule_model.dart' as _i7;
import 'package:synclinkiotapp_server/src/generated/protocol.dart' as _i8;

abstract class AutomationRule
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  AutomationRule._({
    this.id,
    required this.displayName,
    required this.enabled,
    required this.tag,
    required this.authUserId,
    this.authUser,
    this.sensorTriggerId,
    this.sensorTrigger,
    this.manualTaskId,
    this.manualTask,
    this.timerId,
    this.timer,
    this.scheduleId,
    this.schedule,
  });

  factory AutomationRule({
    int? id,
    required String displayName,
    required bool enabled,
    required _i2.RuleType tag,
    required _i1.UuidValue authUserId,
    _i3.AuthUser? authUser,
    int? sensorTriggerId,
    _i4.RuleSensorTriggerModel? sensorTrigger,
    int? manualTaskId,
    _i5.RuleManualTaskModel? manualTask,
    int? timerId,
    _i6.RuleTimerModel? timer,
    int? scheduleId,
    _i7.RuleScheduleModel? schedule,
  }) = _AutomationRuleImpl;

  factory AutomationRule.fromJson(Map<String, dynamic> jsonSerialization) {
    return AutomationRule(
      id: jsonSerialization['id'] as int?,
      displayName: jsonSerialization['displayName'] as String,
      enabled: jsonSerialization['enabled'] as bool,
      tag: _i2.RuleType.fromJson((jsonSerialization['tag'] as String)),
      authUserId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i8.Protocol().deserialize<_i3.AuthUser>(
              jsonSerialization['authUser'],
            ),
      sensorTriggerId: jsonSerialization['sensorTriggerId'] as int?,
      sensorTrigger: jsonSerialization['sensorTrigger'] == null
          ? null
          : _i8.Protocol().deserialize<_i4.RuleSensorTriggerModel>(
              jsonSerialization['sensorTrigger'],
            ),
      manualTaskId: jsonSerialization['manualTaskId'] as int?,
      manualTask: jsonSerialization['manualTask'] == null
          ? null
          : _i8.Protocol().deserialize<_i5.RuleManualTaskModel>(
              jsonSerialization['manualTask'],
            ),
      timerId: jsonSerialization['timerId'] as int?,
      timer: jsonSerialization['timer'] == null
          ? null
          : _i8.Protocol().deserialize<_i6.RuleTimerModel>(
              jsonSerialization['timer'],
            ),
      scheduleId: jsonSerialization['scheduleId'] as int?,
      schedule: jsonSerialization['schedule'] == null
          ? null
          : _i8.Protocol().deserialize<_i7.RuleScheduleModel>(
              jsonSerialization['schedule'],
            ),
    );
  }

  static final t = AutomationRuleTable();

  static const db = AutomationRuleRepository._();

  @override
  int? id;

  String displayName;

  bool enabled;

  _i2.RuleType tag;

  _i1.UuidValue authUserId;

  _i3.AuthUser? authUser;

  int? sensorTriggerId;

  _i4.RuleSensorTriggerModel? sensorTrigger;

  int? manualTaskId;

  _i5.RuleManualTaskModel? manualTask;

  int? timerId;

  _i6.RuleTimerModel? timer;

  int? scheduleId;

  _i7.RuleScheduleModel? schedule;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [AutomationRule]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AutomationRule copyWith({
    int? id,
    String? displayName,
    bool? enabled,
    _i2.RuleType? tag,
    _i1.UuidValue? authUserId,
    _i3.AuthUser? authUser,
    int? sensorTriggerId,
    _i4.RuleSensorTriggerModel? sensorTrigger,
    int? manualTaskId,
    _i5.RuleManualTaskModel? manualTask,
    int? timerId,
    _i6.RuleTimerModel? timer,
    int? scheduleId,
    _i7.RuleScheduleModel? schedule,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AutomationRule',
      if (id != null) 'id': id,
      'displayName': displayName,
      'enabled': enabled,
      'tag': tag.toJson(),
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      if (sensorTriggerId != null) 'sensorTriggerId': sensorTriggerId,
      if (sensorTrigger != null) 'sensorTrigger': sensorTrigger?.toJson(),
      if (manualTaskId != null) 'manualTaskId': manualTaskId,
      if (manualTask != null) 'manualTask': manualTask?.toJson(),
      if (timerId != null) 'timerId': timerId,
      if (timer != null) 'timer': timer?.toJson(),
      if (scheduleId != null) 'scheduleId': scheduleId,
      if (schedule != null) 'schedule': schedule?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AutomationRule',
      if (id != null) 'id': id,
      'displayName': displayName,
      'enabled': enabled,
      'tag': tag.toJson(),
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJsonForProtocol(),
      if (sensorTriggerId != null) 'sensorTriggerId': sensorTriggerId,
      if (sensorTrigger != null)
        'sensorTrigger': sensorTrigger?.toJsonForProtocol(),
      if (manualTaskId != null) 'manualTaskId': manualTaskId,
      if (manualTask != null) 'manualTask': manualTask?.toJsonForProtocol(),
      if (timerId != null) 'timerId': timerId,
      if (timer != null) 'timer': timer?.toJsonForProtocol(),
      if (scheduleId != null) 'scheduleId': scheduleId,
      if (schedule != null) 'schedule': schedule?.toJsonForProtocol(),
    };
  }

  static AutomationRuleInclude include({
    _i3.AuthUserInclude? authUser,
    _i4.RuleSensorTriggerModelInclude? sensorTrigger,
    _i5.RuleManualTaskModelInclude? manualTask,
    _i6.RuleTimerModelInclude? timer,
    _i7.RuleScheduleModelInclude? schedule,
  }) {
    return AutomationRuleInclude._(
      authUser: authUser,
      sensorTrigger: sensorTrigger,
      manualTask: manualTask,
      timer: timer,
      schedule: schedule,
    );
  }

  static AutomationRuleIncludeList includeList({
    _i1.WhereExpressionBuilder<AutomationRuleTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AutomationRuleTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AutomationRuleTable>? orderByList,
    AutomationRuleInclude? include,
  }) {
    return AutomationRuleIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AutomationRule.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(AutomationRule.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AutomationRuleImpl extends AutomationRule {
  _AutomationRuleImpl({
    int? id,
    required String displayName,
    required bool enabled,
    required _i2.RuleType tag,
    required _i1.UuidValue authUserId,
    _i3.AuthUser? authUser,
    int? sensorTriggerId,
    _i4.RuleSensorTriggerModel? sensorTrigger,
    int? manualTaskId,
    _i5.RuleManualTaskModel? manualTask,
    int? timerId,
    _i6.RuleTimerModel? timer,
    int? scheduleId,
    _i7.RuleScheduleModel? schedule,
  }) : super._(
         id: id,
         displayName: displayName,
         enabled: enabled,
         tag: tag,
         authUserId: authUserId,
         authUser: authUser,
         sensorTriggerId: sensorTriggerId,
         sensorTrigger: sensorTrigger,
         manualTaskId: manualTaskId,
         manualTask: manualTask,
         timerId: timerId,
         timer: timer,
         scheduleId: scheduleId,
         schedule: schedule,
       );

  /// Returns a shallow copy of this [AutomationRule]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  AutomationRule copyWith({
    Object? id = _Undefined,
    String? displayName,
    bool? enabled,
    _i2.RuleType? tag,
    _i1.UuidValue? authUserId,
    Object? authUser = _Undefined,
    Object? sensorTriggerId = _Undefined,
    Object? sensorTrigger = _Undefined,
    Object? manualTaskId = _Undefined,
    Object? manualTask = _Undefined,
    Object? timerId = _Undefined,
    Object? timer = _Undefined,
    Object? scheduleId = _Undefined,
    Object? schedule = _Undefined,
  }) {
    return AutomationRule(
      id: id is int? ? id : this.id,
      displayName: displayName ?? this.displayName,
      enabled: enabled ?? this.enabled,
      tag: tag ?? this.tag,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _i3.AuthUser?
          ? authUser
          : this.authUser?.copyWith(),
      sensorTriggerId: sensorTriggerId is int?
          ? sensorTriggerId
          : this.sensorTriggerId,
      sensorTrigger: sensorTrigger is _i4.RuleSensorTriggerModel?
          ? sensorTrigger
          : this.sensorTrigger?.copyWith(),
      manualTaskId: manualTaskId is int? ? manualTaskId : this.manualTaskId,
      manualTask: manualTask is _i5.RuleManualTaskModel?
          ? manualTask
          : this.manualTask?.copyWith(),
      timerId: timerId is int? ? timerId : this.timerId,
      timer: timer is _i6.RuleTimerModel? ? timer : this.timer?.copyWith(),
      scheduleId: scheduleId is int? ? scheduleId : this.scheduleId,
      schedule: schedule is _i7.RuleScheduleModel?
          ? schedule
          : this.schedule?.copyWith(),
    );
  }
}

class AutomationRuleUpdateTable extends _i1.UpdateTable<AutomationRuleTable> {
  AutomationRuleUpdateTable(super.table);

  _i1.ColumnValue<String, String> displayName(String value) => _i1.ColumnValue(
    table.displayName,
    value,
  );

  _i1.ColumnValue<bool, bool> enabled(bool value) => _i1.ColumnValue(
    table.enabled,
    value,
  );

  _i1.ColumnValue<_i2.RuleType, _i2.RuleType> tag(_i2.RuleType value) =>
      _i1.ColumnValue(
        table.tag,
        value,
      );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> authUserId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.authUserId,
    value,
  );

  _i1.ColumnValue<int, int> sensorTriggerId(int? value) => _i1.ColumnValue(
    table.sensorTriggerId,
    value,
  );

  _i1.ColumnValue<int, int> manualTaskId(int? value) => _i1.ColumnValue(
    table.manualTaskId,
    value,
  );

  _i1.ColumnValue<int, int> timerId(int? value) => _i1.ColumnValue(
    table.timerId,
    value,
  );

  _i1.ColumnValue<int, int> scheduleId(int? value) => _i1.ColumnValue(
    table.scheduleId,
    value,
  );
}

class AutomationRuleTable extends _i1.Table<int?> {
  AutomationRuleTable({super.tableRelation})
    : super(tableName: 'automation_rule') {
    updateTable = AutomationRuleUpdateTable(this);
    displayName = _i1.ColumnString(
      'displayName',
      this,
    );
    enabled = _i1.ColumnBool(
      'enabled',
      this,
    );
    tag = _i1.ColumnEnum(
      'tag',
      this,
      _i1.EnumSerialization.byName,
    );
    authUserId = _i1.ColumnUuid(
      'authUserId',
      this,
    );
    sensorTriggerId = _i1.ColumnInt(
      'sensorTriggerId',
      this,
    );
    manualTaskId = _i1.ColumnInt(
      'manualTaskId',
      this,
    );
    timerId = _i1.ColumnInt(
      'timerId',
      this,
    );
    scheduleId = _i1.ColumnInt(
      'scheduleId',
      this,
    );
  }

  late final AutomationRuleUpdateTable updateTable;

  late final _i1.ColumnString displayName;

  late final _i1.ColumnBool enabled;

  late final _i1.ColumnEnum<_i2.RuleType> tag;

  late final _i1.ColumnUuid authUserId;

  _i3.AuthUserTable? _authUser;

  late final _i1.ColumnInt sensorTriggerId;

  _i4.RuleSensorTriggerModelTable? _sensorTrigger;

  late final _i1.ColumnInt manualTaskId;

  _i5.RuleManualTaskModelTable? _manualTask;

  late final _i1.ColumnInt timerId;

  _i6.RuleTimerModelTable? _timer;

  late final _i1.ColumnInt scheduleId;

  _i7.RuleScheduleModelTable? _schedule;

  _i3.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _i1.createRelationTable(
      relationFieldName: 'authUser',
      field: AutomationRule.t.authUserId,
      foreignField: _i3.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i3.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _authUser!;
  }

  _i4.RuleSensorTriggerModelTable get sensorTrigger {
    if (_sensorTrigger != null) return _sensorTrigger!;
    _sensorTrigger = _i1.createRelationTable(
      relationFieldName: 'sensorTrigger',
      field: AutomationRule.t.sensorTriggerId,
      foreignField: _i4.RuleSensorTriggerModel.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i4.RuleSensorTriggerModelTable(tableRelation: foreignTableRelation),
    );
    return _sensorTrigger!;
  }

  _i5.RuleManualTaskModelTable get manualTask {
    if (_manualTask != null) return _manualTask!;
    _manualTask = _i1.createRelationTable(
      relationFieldName: 'manualTask',
      field: AutomationRule.t.manualTaskId,
      foreignField: _i5.RuleManualTaskModel.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i5.RuleManualTaskModelTable(tableRelation: foreignTableRelation),
    );
    return _manualTask!;
  }

  _i6.RuleTimerModelTable get timer {
    if (_timer != null) return _timer!;
    _timer = _i1.createRelationTable(
      relationFieldName: 'timer',
      field: AutomationRule.t.timerId,
      foreignField: _i6.RuleTimerModel.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i6.RuleTimerModelTable(tableRelation: foreignTableRelation),
    );
    return _timer!;
  }

  _i7.RuleScheduleModelTable get schedule {
    if (_schedule != null) return _schedule!;
    _schedule = _i1.createRelationTable(
      relationFieldName: 'schedule',
      field: AutomationRule.t.scheduleId,
      foreignField: _i7.RuleScheduleModel.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i7.RuleScheduleModelTable(tableRelation: foreignTableRelation),
    );
    return _schedule!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    displayName,
    enabled,
    tag,
    authUserId,
    sensorTriggerId,
    manualTaskId,
    timerId,
    scheduleId,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'authUser') {
      return authUser;
    }
    if (relationField == 'sensorTrigger') {
      return sensorTrigger;
    }
    if (relationField == 'manualTask') {
      return manualTask;
    }
    if (relationField == 'timer') {
      return timer;
    }
    if (relationField == 'schedule') {
      return schedule;
    }
    return null;
  }
}

class AutomationRuleInclude extends _i1.IncludeObject {
  AutomationRuleInclude._({
    _i3.AuthUserInclude? authUser,
    _i4.RuleSensorTriggerModelInclude? sensorTrigger,
    _i5.RuleManualTaskModelInclude? manualTask,
    _i6.RuleTimerModelInclude? timer,
    _i7.RuleScheduleModelInclude? schedule,
  }) {
    _authUser = authUser;
    _sensorTrigger = sensorTrigger;
    _manualTask = manualTask;
    _timer = timer;
    _schedule = schedule;
  }

  _i3.AuthUserInclude? _authUser;

  _i4.RuleSensorTriggerModelInclude? _sensorTrigger;

  _i5.RuleManualTaskModelInclude? _manualTask;

  _i6.RuleTimerModelInclude? _timer;

  _i7.RuleScheduleModelInclude? _schedule;

  @override
  Map<String, _i1.Include?> get includes => {
    'authUser': _authUser,
    'sensorTrigger': _sensorTrigger,
    'manualTask': _manualTask,
    'timer': _timer,
    'schedule': _schedule,
  };

  @override
  _i1.Table<int?> get table => AutomationRule.t;
}

class AutomationRuleIncludeList extends _i1.IncludeList {
  AutomationRuleIncludeList._({
    _i1.WhereExpressionBuilder<AutomationRuleTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AutomationRule.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => AutomationRule.t;
}

class AutomationRuleRepository {
  const AutomationRuleRepository._();

  final attachRow = const AutomationRuleAttachRowRepository._();

  final detachRow = const AutomationRuleDetachRowRepository._();

  /// Returns a list of [AutomationRule]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<AutomationRule>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<AutomationRuleTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AutomationRuleTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AutomationRuleTable>? orderByList,
    _i1.Transaction? transaction,
    AutomationRuleInclude? include,
  }) async {
    return session.db.find<AutomationRule>(
      where: where?.call(AutomationRule.t),
      orderBy: orderBy?.call(AutomationRule.t),
      orderByList: orderByList?.call(AutomationRule.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [AutomationRule] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<AutomationRule?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<AutomationRuleTable>? where,
    int? offset,
    _i1.OrderByBuilder<AutomationRuleTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AutomationRuleTable>? orderByList,
    _i1.Transaction? transaction,
    AutomationRuleInclude? include,
  }) async {
    return session.db.findFirstRow<AutomationRule>(
      where: where?.call(AutomationRule.t),
      orderBy: orderBy?.call(AutomationRule.t),
      orderByList: orderByList?.call(AutomationRule.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [AutomationRule] by its [id] or null if no such row exists.
  Future<AutomationRule?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    AutomationRuleInclude? include,
  }) async {
    return session.db.findById<AutomationRule>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [AutomationRule]s in the list and returns the inserted rows.
  ///
  /// The returned [AutomationRule]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<AutomationRule>> insert(
    _i1.Session session,
    List<AutomationRule> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<AutomationRule>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [AutomationRule] and returns the inserted row.
  ///
  /// The returned [AutomationRule] will have its `id` field set.
  Future<AutomationRule> insertRow(
    _i1.Session session,
    AutomationRule row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<AutomationRule>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [AutomationRule]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<AutomationRule>> update(
    _i1.Session session,
    List<AutomationRule> rows, {
    _i1.ColumnSelections<AutomationRuleTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<AutomationRule>(
      rows,
      columns: columns?.call(AutomationRule.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AutomationRule]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AutomationRule> updateRow(
    _i1.Session session,
    AutomationRule row, {
    _i1.ColumnSelections<AutomationRuleTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<AutomationRule>(
      row,
      columns: columns?.call(AutomationRule.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AutomationRule] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AutomationRule?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<AutomationRuleUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<AutomationRule>(
      id,
      columnValues: columnValues(AutomationRule.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AutomationRule]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<AutomationRule>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<AutomationRuleUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<AutomationRuleTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AutomationRuleTable>? orderBy,
    _i1.OrderByListBuilder<AutomationRuleTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<AutomationRule>(
      columnValues: columnValues(AutomationRule.t.updateTable),
      where: where(AutomationRule.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AutomationRule.t),
      orderByList: orderByList?.call(AutomationRule.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [AutomationRule]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<AutomationRule>> delete(
    _i1.Session session,
    List<AutomationRule> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<AutomationRule>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [AutomationRule].
  Future<AutomationRule> deleteRow(
    _i1.Session session,
    AutomationRule row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AutomationRule>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<AutomationRule>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<AutomationRuleTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<AutomationRule>(
      where: where(AutomationRule.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<AutomationRuleTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<AutomationRule>(
      where: where?.call(AutomationRule.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class AutomationRuleAttachRowRepository {
  const AutomationRuleAttachRowRepository._();

  /// Creates a relation between the given [AutomationRule] and [AuthUser]
  /// by setting the [AutomationRule]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _i1.Session session,
    AutomationRule automationRule,
    _i3.AuthUser authUser, {
    _i1.Transaction? transaction,
  }) async {
    if (automationRule.id == null) {
      throw ArgumentError.notNull('automationRule.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $automationRule = automationRule.copyWith(authUserId: authUser.id);
    await session.db.updateRow<AutomationRule>(
      $automationRule,
      columns: [AutomationRule.t.authUserId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [AutomationRule] and [RuleSensorTriggerModel]
  /// by setting the [AutomationRule]'s foreign key `sensorTriggerId` to refer to the [RuleSensorTriggerModel].
  Future<void> sensorTrigger(
    _i1.Session session,
    AutomationRule automationRule,
    _i4.RuleSensorTriggerModel sensorTrigger, {
    _i1.Transaction? transaction,
  }) async {
    if (automationRule.id == null) {
      throw ArgumentError.notNull('automationRule.id');
    }
    if (sensorTrigger.id == null) {
      throw ArgumentError.notNull('sensorTrigger.id');
    }

    var $automationRule = automationRule.copyWith(
      sensorTriggerId: sensorTrigger.id,
    );
    await session.db.updateRow<AutomationRule>(
      $automationRule,
      columns: [AutomationRule.t.sensorTriggerId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [AutomationRule] and [RuleManualTaskModel]
  /// by setting the [AutomationRule]'s foreign key `manualTaskId` to refer to the [RuleManualTaskModel].
  Future<void> manualTask(
    _i1.Session session,
    AutomationRule automationRule,
    _i5.RuleManualTaskModel manualTask, {
    _i1.Transaction? transaction,
  }) async {
    if (automationRule.id == null) {
      throw ArgumentError.notNull('automationRule.id');
    }
    if (manualTask.id == null) {
      throw ArgumentError.notNull('manualTask.id');
    }

    var $automationRule = automationRule.copyWith(manualTaskId: manualTask.id);
    await session.db.updateRow<AutomationRule>(
      $automationRule,
      columns: [AutomationRule.t.manualTaskId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [AutomationRule] and [RuleTimerModel]
  /// by setting the [AutomationRule]'s foreign key `timerId` to refer to the [RuleTimerModel].
  Future<void> timer(
    _i1.Session session,
    AutomationRule automationRule,
    _i6.RuleTimerModel timer, {
    _i1.Transaction? transaction,
  }) async {
    if (automationRule.id == null) {
      throw ArgumentError.notNull('automationRule.id');
    }
    if (timer.id == null) {
      throw ArgumentError.notNull('timer.id');
    }

    var $automationRule = automationRule.copyWith(timerId: timer.id);
    await session.db.updateRow<AutomationRule>(
      $automationRule,
      columns: [AutomationRule.t.timerId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [AutomationRule] and [RuleScheduleModel]
  /// by setting the [AutomationRule]'s foreign key `scheduleId` to refer to the [RuleScheduleModel].
  Future<void> schedule(
    _i1.Session session,
    AutomationRule automationRule,
    _i7.RuleScheduleModel schedule, {
    _i1.Transaction? transaction,
  }) async {
    if (automationRule.id == null) {
      throw ArgumentError.notNull('automationRule.id');
    }
    if (schedule.id == null) {
      throw ArgumentError.notNull('schedule.id');
    }

    var $automationRule = automationRule.copyWith(scheduleId: schedule.id);
    await session.db.updateRow<AutomationRule>(
      $automationRule,
      columns: [AutomationRule.t.scheduleId],
      transaction: transaction,
    );
  }
}

class AutomationRuleDetachRowRepository {
  const AutomationRuleDetachRowRepository._();

  /// Detaches the relation between this [AutomationRule] and the [RuleSensorTriggerModel] set in `sensorTrigger`
  /// by setting the [AutomationRule]'s foreign key `sensorTriggerId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> sensorTrigger(
    _i1.Session session,
    AutomationRule automationRule, {
    _i1.Transaction? transaction,
  }) async {
    if (automationRule.id == null) {
      throw ArgumentError.notNull('automationRule.id');
    }

    var $automationRule = automationRule.copyWith(sensorTriggerId: null);
    await session.db.updateRow<AutomationRule>(
      $automationRule,
      columns: [AutomationRule.t.sensorTriggerId],
      transaction: transaction,
    );
  }

  /// Detaches the relation between this [AutomationRule] and the [RuleManualTaskModel] set in `manualTask`
  /// by setting the [AutomationRule]'s foreign key `manualTaskId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> manualTask(
    _i1.Session session,
    AutomationRule automationRule, {
    _i1.Transaction? transaction,
  }) async {
    if (automationRule.id == null) {
      throw ArgumentError.notNull('automationRule.id');
    }

    var $automationRule = automationRule.copyWith(manualTaskId: null);
    await session.db.updateRow<AutomationRule>(
      $automationRule,
      columns: [AutomationRule.t.manualTaskId],
      transaction: transaction,
    );
  }

  /// Detaches the relation between this [AutomationRule] and the [RuleTimerModel] set in `timer`
  /// by setting the [AutomationRule]'s foreign key `timerId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> timer(
    _i1.Session session,
    AutomationRule automationRule, {
    _i1.Transaction? transaction,
  }) async {
    if (automationRule.id == null) {
      throw ArgumentError.notNull('automationRule.id');
    }

    var $automationRule = automationRule.copyWith(timerId: null);
    await session.db.updateRow<AutomationRule>(
      $automationRule,
      columns: [AutomationRule.t.timerId],
      transaction: transaction,
    );
  }

  /// Detaches the relation between this [AutomationRule] and the [RuleScheduleModel] set in `schedule`
  /// by setting the [AutomationRule]'s foreign key `scheduleId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> schedule(
    _i1.Session session,
    AutomationRule automationRule, {
    _i1.Transaction? transaction,
  }) async {
    if (automationRule.id == null) {
      throw ArgumentError.notNull('automationRule.id');
    }

    var $automationRule = automationRule.copyWith(scheduleId: null);
    await session.db.updateRow<AutomationRule>(
      $automationRule,
      columns: [AutomationRule.t.scheduleId],
      transaction: transaction,
    );
  }
}
