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
import '../../../models/rule/schedules/schedule_timer.dart' as _i4;
import 'package:synclinkiotapp_server/src/generated/protocol.dart' as _i5;

abstract class RuleScheduleModel
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  RuleScheduleModel._({
    this.id,
    this.rule,
    this.relayOptions,
    required this.weekendOptions,
  });

  factory RuleScheduleModel({
    int? id,
    _i2.AutomationRule? rule,
    List<_i3.SensorTriggerOption>? relayOptions,
    required List<_i4.ScheduleTimer> weekendOptions,
  }) = _RuleScheduleModelImpl;

  factory RuleScheduleModel.fromJson(Map<String, dynamic> jsonSerialization) {
    return RuleScheduleModel(
      id: jsonSerialization['id'] as int?,
      rule: jsonSerialization['rule'] == null
          ? null
          : _i5.Protocol().deserialize<_i2.AutomationRule>(
              jsonSerialization['rule'],
            ),
      relayOptions: jsonSerialization['relayOptions'] == null
          ? null
          : _i5.Protocol().deserialize<List<_i3.SensorTriggerOption>>(
              jsonSerialization['relayOptions'],
            ),
      weekendOptions: _i5.Protocol().deserialize<List<_i4.ScheduleTimer>>(
        jsonSerialization['weekendOptions'],
      ),
    );
  }

  static final t = RuleScheduleModelTable();

  static const db = RuleScheduleModelRepository._();

  @override
  int? id;

  _i2.AutomationRule? rule;

  List<_i3.SensorTriggerOption>? relayOptions;

  List<_i4.ScheduleTimer> weekendOptions;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [RuleScheduleModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RuleScheduleModel copyWith({
    int? id,
    _i2.AutomationRule? rule,
    List<_i3.SensorTriggerOption>? relayOptions,
    List<_i4.ScheduleTimer>? weekendOptions,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RuleScheduleModel',
      if (id != null) 'id': id,
      if (rule != null) 'rule': rule?.toJson(),
      if (relayOptions != null)
        'relayOptions': relayOptions?.toJson(valueToJson: (v) => v.toJson()),
      'weekendOptions': weekendOptions.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RuleScheduleModel',
      if (id != null) 'id': id,
      if (rule != null) 'rule': rule?.toJsonForProtocol(),
      if (relayOptions != null)
        'relayOptions': relayOptions?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
      'weekendOptions': weekendOptions.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  static RuleScheduleModelInclude include({_i2.AutomationRuleInclude? rule}) {
    return RuleScheduleModelInclude._(rule: rule);
  }

  static RuleScheduleModelIncludeList includeList({
    _i1.WhereExpressionBuilder<RuleScheduleModelTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RuleScheduleModelTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RuleScheduleModelTable>? orderByList,
    RuleScheduleModelInclude? include,
  }) {
    return RuleScheduleModelIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RuleScheduleModel.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(RuleScheduleModel.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RuleScheduleModelImpl extends RuleScheduleModel {
  _RuleScheduleModelImpl({
    int? id,
    _i2.AutomationRule? rule,
    List<_i3.SensorTriggerOption>? relayOptions,
    required List<_i4.ScheduleTimer> weekendOptions,
  }) : super._(
         id: id,
         rule: rule,
         relayOptions: relayOptions,
         weekendOptions: weekendOptions,
       );

  /// Returns a shallow copy of this [RuleScheduleModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RuleScheduleModel copyWith({
    Object? id = _Undefined,
    Object? rule = _Undefined,
    Object? relayOptions = _Undefined,
    List<_i4.ScheduleTimer>? weekendOptions,
  }) {
    return RuleScheduleModel(
      id: id is int? ? id : this.id,
      rule: rule is _i2.AutomationRule? ? rule : this.rule?.copyWith(),
      relayOptions: relayOptions is List<_i3.SensorTriggerOption>?
          ? relayOptions
          : this.relayOptions?.map((e0) => e0.copyWith()).toList(),
      weekendOptions:
          weekendOptions ??
          this.weekendOptions.map((e0) => e0.copyWith()).toList(),
    );
  }
}

class RuleScheduleModelUpdateTable
    extends _i1.UpdateTable<RuleScheduleModelTable> {
  RuleScheduleModelUpdateTable(super.table);

  _i1.ColumnValue<List<_i3.SensorTriggerOption>, List<_i3.SensorTriggerOption>>
  relayOptions(List<_i3.SensorTriggerOption>? value) => _i1.ColumnValue(
    table.relayOptions,
    value,
  );

  _i1.ColumnValue<List<_i4.ScheduleTimer>, List<_i4.ScheduleTimer>>
  weekendOptions(List<_i4.ScheduleTimer> value) => _i1.ColumnValue(
    table.weekendOptions,
    value,
  );
}

class RuleScheduleModelTable extends _i1.Table<int?> {
  RuleScheduleModelTable({super.tableRelation})
    : super(tableName: 'rule_schedule_model') {
    updateTable = RuleScheduleModelUpdateTable(this);
    relayOptions = _i1.ColumnSerializable<List<_i3.SensorTriggerOption>>(
      'relayOptions',
      this,
    );
    weekendOptions = _i1.ColumnSerializable<List<_i4.ScheduleTimer>>(
      'weekendOptions',
      this,
    );
  }

  late final RuleScheduleModelUpdateTable updateTable;

  _i2.AutomationRuleTable? _rule;

  late final _i1.ColumnSerializable<List<_i3.SensorTriggerOption>> relayOptions;

  late final _i1.ColumnSerializable<List<_i4.ScheduleTimer>> weekendOptions;

  _i2.AutomationRuleTable get rule {
    if (_rule != null) return _rule!;
    _rule = _i1.createRelationTable(
      relationFieldName: 'rule',
      field: RuleScheduleModel.t.id,
      foreignField: _i2.AutomationRule.t.scheduleId,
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
    weekendOptions,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'rule') {
      return rule;
    }
    return null;
  }
}

class RuleScheduleModelInclude extends _i1.IncludeObject {
  RuleScheduleModelInclude._({_i2.AutomationRuleInclude? rule}) {
    _rule = rule;
  }

  _i2.AutomationRuleInclude? _rule;

  @override
  Map<String, _i1.Include?> get includes => {'rule': _rule};

  @override
  _i1.Table<int?> get table => RuleScheduleModel.t;
}

class RuleScheduleModelIncludeList extends _i1.IncludeList {
  RuleScheduleModelIncludeList._({
    _i1.WhereExpressionBuilder<RuleScheduleModelTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RuleScheduleModel.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => RuleScheduleModel.t;
}

class RuleScheduleModelRepository {
  const RuleScheduleModelRepository._();

  final attachRow = const RuleScheduleModelAttachRowRepository._();

  final detachRow = const RuleScheduleModelDetachRowRepository._();

  /// Returns a list of [RuleScheduleModel]s matching the given query parameters.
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
  Future<List<RuleScheduleModel>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<RuleScheduleModelTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RuleScheduleModelTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RuleScheduleModelTable>? orderByList,
    _i1.Transaction? transaction,
    RuleScheduleModelInclude? include,
  }) async {
    return session.db.find<RuleScheduleModel>(
      where: where?.call(RuleScheduleModel.t),
      orderBy: orderBy?.call(RuleScheduleModel.t),
      orderByList: orderByList?.call(RuleScheduleModel.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [RuleScheduleModel] matching the given query parameters.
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
  Future<RuleScheduleModel?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<RuleScheduleModelTable>? where,
    int? offset,
    _i1.OrderByBuilder<RuleScheduleModelTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RuleScheduleModelTable>? orderByList,
    _i1.Transaction? transaction,
    RuleScheduleModelInclude? include,
  }) async {
    return session.db.findFirstRow<RuleScheduleModel>(
      where: where?.call(RuleScheduleModel.t),
      orderBy: orderBy?.call(RuleScheduleModel.t),
      orderByList: orderByList?.call(RuleScheduleModel.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [RuleScheduleModel] by its [id] or null if no such row exists.
  Future<RuleScheduleModel?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    RuleScheduleModelInclude? include,
  }) async {
    return session.db.findById<RuleScheduleModel>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [RuleScheduleModel]s in the list and returns the inserted rows.
  ///
  /// The returned [RuleScheduleModel]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<RuleScheduleModel>> insert(
    _i1.Session session,
    List<RuleScheduleModel> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<RuleScheduleModel>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [RuleScheduleModel] and returns the inserted row.
  ///
  /// The returned [RuleScheduleModel] will have its `id` field set.
  Future<RuleScheduleModel> insertRow(
    _i1.Session session,
    RuleScheduleModel row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<RuleScheduleModel>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [RuleScheduleModel]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<RuleScheduleModel>> update(
    _i1.Session session,
    List<RuleScheduleModel> rows, {
    _i1.ColumnSelections<RuleScheduleModelTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<RuleScheduleModel>(
      rows,
      columns: columns?.call(RuleScheduleModel.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RuleScheduleModel]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RuleScheduleModel> updateRow(
    _i1.Session session,
    RuleScheduleModel row, {
    _i1.ColumnSelections<RuleScheduleModelTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<RuleScheduleModel>(
      row,
      columns: columns?.call(RuleScheduleModel.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RuleScheduleModel] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RuleScheduleModel?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<RuleScheduleModelUpdateTable>
    columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<RuleScheduleModel>(
      id,
      columnValues: columnValues(RuleScheduleModel.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RuleScheduleModel]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<RuleScheduleModel>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<RuleScheduleModelUpdateTable>
    columnValues,
    required _i1.WhereExpressionBuilder<RuleScheduleModelTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RuleScheduleModelTable>? orderBy,
    _i1.OrderByListBuilder<RuleScheduleModelTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<RuleScheduleModel>(
      columnValues: columnValues(RuleScheduleModel.t.updateTable),
      where: where(RuleScheduleModel.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RuleScheduleModel.t),
      orderByList: orderByList?.call(RuleScheduleModel.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [RuleScheduleModel]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<RuleScheduleModel>> delete(
    _i1.Session session,
    List<RuleScheduleModel> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<RuleScheduleModel>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [RuleScheduleModel].
  Future<RuleScheduleModel> deleteRow(
    _i1.Session session,
    RuleScheduleModel row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RuleScheduleModel>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<RuleScheduleModel>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<RuleScheduleModelTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<RuleScheduleModel>(
      where: where(RuleScheduleModel.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<RuleScheduleModelTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<RuleScheduleModel>(
      where: where?.call(RuleScheduleModel.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class RuleScheduleModelAttachRowRepository {
  const RuleScheduleModelAttachRowRepository._();

  /// Creates a relation between the given [RuleScheduleModel] and [AutomationRule]
  /// by setting the [RuleScheduleModel]'s foreign key `id` to refer to the [AutomationRule].
  Future<void> rule(
    _i1.Session session,
    RuleScheduleModel ruleScheduleModel,
    _i2.AutomationRule rule, {
    _i1.Transaction? transaction,
  }) async {
    if (rule.id == null) {
      throw ArgumentError.notNull('rule.id');
    }
    if (ruleScheduleModel.id == null) {
      throw ArgumentError.notNull('ruleScheduleModel.id');
    }

    var $rule = rule.copyWith(scheduleId: ruleScheduleModel.id);
    await session.db.updateRow<_i2.AutomationRule>(
      $rule,
      columns: [_i2.AutomationRule.t.scheduleId],
      transaction: transaction,
    );
  }
}

class RuleScheduleModelDetachRowRepository {
  const RuleScheduleModelDetachRowRepository._();

  /// Detaches the relation between this [RuleScheduleModel] and the [AutomationRule] set in `rule`
  /// by setting the [RuleScheduleModel]'s foreign key `id` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> rule(
    _i1.Session session,
    RuleScheduleModel ruleScheduleModel, {
    _i1.Transaction? transaction,
  }) async {
    var $rule = ruleScheduleModel.rule;

    if ($rule == null) {
      throw ArgumentError.notNull('ruleScheduleModel.rule');
    }
    if ($rule.id == null) {
      throw ArgumentError.notNull('ruleScheduleModel.rule.id');
    }
    if (ruleScheduleModel.id == null) {
      throw ArgumentError.notNull('ruleScheduleModel.id');
    }

    var $$rule = $rule.copyWith(scheduleId: null);
    await session.db.updateRow<_i2.AutomationRule>(
      $$rule,
      columns: [_i2.AutomationRule.t.scheduleId],
      transaction: transaction,
    );
  }
}
