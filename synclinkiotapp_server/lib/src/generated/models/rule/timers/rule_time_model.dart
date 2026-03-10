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
import '../../../models/rule/rule_model.dart' as _i2;
import '../../../models/rule/sensor_trigger/sensor_trigger_option.dart' as _i3;
import 'package:synclinkiotapp_server/src/generated/protocol.dart' as _i4;

abstract class RuleTimerModel
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  RuleTimerModel._({
    this.id,
    this.rule,
    this.relayOptions,
    this.startTime,
    this.stopTime,
    this.duration,
    this.interval,
    this.frequency,
  });

  factory RuleTimerModel({
    int? id,
    _i2.AutomationRule? rule,
    List<_i3.SensorTriggerOption>? relayOptions,
    String? startTime,
    String? stopTime,
    int? duration,
    int? interval,
    int? frequency,
  }) = _RuleTimerModelImpl;

  factory RuleTimerModel.fromJson(Map<String, dynamic> jsonSerialization) {
    return RuleTimerModel(
      id: jsonSerialization['id'] as int?,
      rule: jsonSerialization['rule'] == null
          ? null
          : _i4.Protocol().deserialize<_i2.AutomationRule>(
              jsonSerialization['rule'],
            ),
      relayOptions: jsonSerialization['relayOptions'] == null
          ? null
          : _i4.Protocol().deserialize<List<_i3.SensorTriggerOption>>(
              jsonSerialization['relayOptions'],
            ),
      startTime: jsonSerialization['startTime'] as String?,
      stopTime: jsonSerialization['stopTime'] as String?,
      duration: jsonSerialization['duration'] as int?,
      interval: jsonSerialization['interval'] as int?,
      frequency: jsonSerialization['frequency'] as int?,
    );
  }

  static final t = RuleTimerModelTable();

  static const db = RuleTimerModelRepository._();

  @override
  int? id;

  _i2.AutomationRule? rule;

  List<_i3.SensorTriggerOption>? relayOptions;

  String? startTime;

  String? stopTime;

  int? duration;

  int? interval;

  int? frequency;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [RuleTimerModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RuleTimerModel copyWith({
    int? id,
    _i2.AutomationRule? rule,
    List<_i3.SensorTriggerOption>? relayOptions,
    String? startTime,
    String? stopTime,
    int? duration,
    int? interval,
    int? frequency,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RuleTimerModel',
      if (id != null) 'id': id,
      if (rule != null) 'rule': rule?.toJson(),
      if (relayOptions != null)
        'relayOptions': relayOptions?.toJson(valueToJson: (v) => v.toJson()),
      if (startTime != null) 'startTime': startTime,
      if (stopTime != null) 'stopTime': stopTime,
      if (duration != null) 'duration': duration,
      if (interval != null) 'interval': interval,
      if (frequency != null) 'frequency': frequency,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RuleTimerModel',
      if (id != null) 'id': id,
      if (rule != null) 'rule': rule?.toJsonForProtocol(),
      if (relayOptions != null)
        'relayOptions': relayOptions?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
      if (startTime != null) 'startTime': startTime,
      if (stopTime != null) 'stopTime': stopTime,
      if (duration != null) 'duration': duration,
      if (interval != null) 'interval': interval,
      if (frequency != null) 'frequency': frequency,
    };
  }

  static RuleTimerModelInclude include({_i2.AutomationRuleInclude? rule}) {
    return RuleTimerModelInclude._(rule: rule);
  }

  static RuleTimerModelIncludeList includeList({
    _i1.WhereExpressionBuilder<RuleTimerModelTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RuleTimerModelTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RuleTimerModelTable>? orderByList,
    RuleTimerModelInclude? include,
  }) {
    return RuleTimerModelIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RuleTimerModel.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(RuleTimerModel.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RuleTimerModelImpl extends RuleTimerModel {
  _RuleTimerModelImpl({
    int? id,
    _i2.AutomationRule? rule,
    List<_i3.SensorTriggerOption>? relayOptions,
    String? startTime,
    String? stopTime,
    int? duration,
    int? interval,
    int? frequency,
  }) : super._(
         id: id,
         rule: rule,
         relayOptions: relayOptions,
         startTime: startTime,
         stopTime: stopTime,
         duration: duration,
         interval: interval,
         frequency: frequency,
       );

  /// Returns a shallow copy of this [RuleTimerModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RuleTimerModel copyWith({
    Object? id = _Undefined,
    Object? rule = _Undefined,
    Object? relayOptions = _Undefined,
    Object? startTime = _Undefined,
    Object? stopTime = _Undefined,
    Object? duration = _Undefined,
    Object? interval = _Undefined,
    Object? frequency = _Undefined,
  }) {
    return RuleTimerModel(
      id: id is int? ? id : this.id,
      rule: rule is _i2.AutomationRule? ? rule : this.rule?.copyWith(),
      relayOptions: relayOptions is List<_i3.SensorTriggerOption>?
          ? relayOptions
          : this.relayOptions?.map((e0) => e0.copyWith()).toList(),
      startTime: startTime is String? ? startTime : this.startTime,
      stopTime: stopTime is String? ? stopTime : this.stopTime,
      duration: duration is int? ? duration : this.duration,
      interval: interval is int? ? interval : this.interval,
      frequency: frequency is int? ? frequency : this.frequency,
    );
  }
}

class RuleTimerModelUpdateTable extends _i1.UpdateTable<RuleTimerModelTable> {
  RuleTimerModelUpdateTable(super.table);

  _i1.ColumnValue<List<_i3.SensorTriggerOption>, List<_i3.SensorTriggerOption>>
  relayOptions(List<_i3.SensorTriggerOption>? value) => _i1.ColumnValue(
    table.relayOptions,
    value,
  );

  _i1.ColumnValue<String, String> startTime(String? value) => _i1.ColumnValue(
    table.startTime,
    value,
  );

  _i1.ColumnValue<String, String> stopTime(String? value) => _i1.ColumnValue(
    table.stopTime,
    value,
  );

  _i1.ColumnValue<int, int> duration(int? value) => _i1.ColumnValue(
    table.duration,
    value,
  );

  _i1.ColumnValue<int, int> interval(int? value) => _i1.ColumnValue(
    table.interval,
    value,
  );

  _i1.ColumnValue<int, int> frequency(int? value) => _i1.ColumnValue(
    table.frequency,
    value,
  );
}

class RuleTimerModelTable extends _i1.Table<int?> {
  RuleTimerModelTable({super.tableRelation})
    : super(tableName: 'rule_timer_model') {
    updateTable = RuleTimerModelUpdateTable(this);
    relayOptions = _i1.ColumnSerializable<List<_i3.SensorTriggerOption>>(
      'relayOptions',
      this,
    );
    startTime = _i1.ColumnString(
      'startTime',
      this,
    );
    stopTime = _i1.ColumnString(
      'stopTime',
      this,
    );
    duration = _i1.ColumnInt(
      'duration',
      this,
    );
    interval = _i1.ColumnInt(
      'interval',
      this,
    );
    frequency = _i1.ColumnInt(
      'frequency',
      this,
    );
  }

  late final RuleTimerModelUpdateTable updateTable;

  _i2.AutomationRuleTable? _rule;

  late final _i1.ColumnSerializable<List<_i3.SensorTriggerOption>> relayOptions;

  late final _i1.ColumnString startTime;

  late final _i1.ColumnString stopTime;

  late final _i1.ColumnInt duration;

  late final _i1.ColumnInt interval;

  late final _i1.ColumnInt frequency;

  _i2.AutomationRuleTable get rule {
    if (_rule != null) return _rule!;
    _rule = _i1.createRelationTable(
      relationFieldName: 'rule',
      field: RuleTimerModel.t.id,
      foreignField: _i2.AutomationRule.t.timerId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.AutomationRuleTable(tableRelation: foreignTableRelation),
    );
    return _rule!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    relayOptions,
    startTime,
    stopTime,
    duration,
    interval,
    frequency,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'rule') {
      return rule;
    }
    return null;
  }
}

class RuleTimerModelInclude extends _i1.IncludeObject {
  RuleTimerModelInclude._({_i2.AutomationRuleInclude? rule}) {
    _rule = rule;
  }

  _i2.AutomationRuleInclude? _rule;

  @override
  Map<String, _i1.Include?> get includes => {'rule': _rule};

  @override
  _i1.Table<int?> get table => RuleTimerModel.t;
}

class RuleTimerModelIncludeList extends _i1.IncludeList {
  RuleTimerModelIncludeList._({
    _i1.WhereExpressionBuilder<RuleTimerModelTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RuleTimerModel.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => RuleTimerModel.t;
}

class RuleTimerModelRepository {
  const RuleTimerModelRepository._();

  final attachRow = const RuleTimerModelAttachRowRepository._();

  final detachRow = const RuleTimerModelDetachRowRepository._();

  /// Returns a list of [RuleTimerModel]s matching the given query parameters.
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
  Future<List<RuleTimerModel>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<RuleTimerModelTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RuleTimerModelTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RuleTimerModelTable>? orderByList,
    _i1.Transaction? transaction,
    RuleTimerModelInclude? include,
  }) async {
    return session.db.find<RuleTimerModel>(
      where: where?.call(RuleTimerModel.t),
      orderBy: orderBy?.call(RuleTimerModel.t),
      orderByList: orderByList?.call(RuleTimerModel.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [RuleTimerModel] matching the given query parameters.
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
  Future<RuleTimerModel?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<RuleTimerModelTable>? where,
    int? offset,
    _i1.OrderByBuilder<RuleTimerModelTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RuleTimerModelTable>? orderByList,
    _i1.Transaction? transaction,
    RuleTimerModelInclude? include,
  }) async {
    return session.db.findFirstRow<RuleTimerModel>(
      where: where?.call(RuleTimerModel.t),
      orderBy: orderBy?.call(RuleTimerModel.t),
      orderByList: orderByList?.call(RuleTimerModel.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [RuleTimerModel] by its [id] or null if no such row exists.
  Future<RuleTimerModel?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    RuleTimerModelInclude? include,
  }) async {
    return session.db.findById<RuleTimerModel>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [RuleTimerModel]s in the list and returns the inserted rows.
  ///
  /// The returned [RuleTimerModel]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<RuleTimerModel>> insert(
    _i1.Session session,
    List<RuleTimerModel> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<RuleTimerModel>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [RuleTimerModel] and returns the inserted row.
  ///
  /// The returned [RuleTimerModel] will have its `id` field set.
  Future<RuleTimerModel> insertRow(
    _i1.Session session,
    RuleTimerModel row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<RuleTimerModel>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [RuleTimerModel]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<RuleTimerModel>> update(
    _i1.Session session,
    List<RuleTimerModel> rows, {
    _i1.ColumnSelections<RuleTimerModelTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<RuleTimerModel>(
      rows,
      columns: columns?.call(RuleTimerModel.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RuleTimerModel]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RuleTimerModel> updateRow(
    _i1.Session session,
    RuleTimerModel row, {
    _i1.ColumnSelections<RuleTimerModelTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<RuleTimerModel>(
      row,
      columns: columns?.call(RuleTimerModel.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RuleTimerModel] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RuleTimerModel?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<RuleTimerModelUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<RuleTimerModel>(
      id,
      columnValues: columnValues(RuleTimerModel.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RuleTimerModel]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<RuleTimerModel>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<RuleTimerModelUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<RuleTimerModelTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RuleTimerModelTable>? orderBy,
    _i1.OrderByListBuilder<RuleTimerModelTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<RuleTimerModel>(
      columnValues: columnValues(RuleTimerModel.t.updateTable),
      where: where(RuleTimerModel.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RuleTimerModel.t),
      orderByList: orderByList?.call(RuleTimerModel.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [RuleTimerModel]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<RuleTimerModel>> delete(
    _i1.Session session,
    List<RuleTimerModel> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<RuleTimerModel>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [RuleTimerModel].
  Future<RuleTimerModel> deleteRow(
    _i1.Session session,
    RuleTimerModel row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RuleTimerModel>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<RuleTimerModel>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<RuleTimerModelTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<RuleTimerModel>(
      where: where(RuleTimerModel.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<RuleTimerModelTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<RuleTimerModel>(
      where: where?.call(RuleTimerModel.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class RuleTimerModelAttachRowRepository {
  const RuleTimerModelAttachRowRepository._();

  /// Creates a relation between the given [RuleTimerModel] and [AutomationRule]
  /// by setting the [RuleTimerModel]'s foreign key `id` to refer to the [AutomationRule].
  Future<void> rule(
    _i1.Session session,
    RuleTimerModel ruleTimerModel,
    _i2.AutomationRule rule, {
    _i1.Transaction? transaction,
  }) async {
    if (rule.id == null) {
      throw ArgumentError.notNull('rule.id');
    }
    if (ruleTimerModel.id == null) {
      throw ArgumentError.notNull('ruleTimerModel.id');
    }

    var $rule = rule.copyWith(timerId: ruleTimerModel.id);
    await session.db.updateRow<_i2.AutomationRule>(
      $rule,
      columns: [_i2.AutomationRule.t.timerId],
      transaction: transaction,
    );
  }
}

class RuleTimerModelDetachRowRepository {
  const RuleTimerModelDetachRowRepository._();

  /// Detaches the relation between this [RuleTimerModel] and the [AutomationRule] set in `rule`
  /// by setting the [RuleTimerModel]'s foreign key `id` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> rule(
    _i1.Session session,
    RuleTimerModel ruleTimerModel, {
    _i1.Transaction? transaction,
  }) async {
    var $rule = ruleTimerModel.rule;

    if ($rule == null) {
      throw ArgumentError.notNull('ruleTimerModel.rule');
    }
    if ($rule.id == null) {
      throw ArgumentError.notNull('ruleTimerModel.rule.id');
    }
    if (ruleTimerModel.id == null) {
      throw ArgumentError.notNull('ruleTimerModel.id');
    }

    var $$rule = $rule.copyWith(timerId: null);
    await session.db.updateRow<_i2.AutomationRule>(
      $$rule,
      columns: [_i2.AutomationRule.t.timerId],
      transaction: transaction,
    );
  }
}
