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

abstract class RuleManualTaskModel
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  RuleManualTaskModel._({
    this.id,
    this.rule,
    this.relayOptions,
    this.duration,
    this.ramps,
  });

  factory RuleManualTaskModel({
    int? id,
    _i2.AutomationRule? rule,
    List<_i3.SensorTriggerOption>? relayOptions,
    int? duration,
    int? ramps,
  }) = _RuleManualTaskModelImpl;

  factory RuleManualTaskModel.fromJson(Map<String, dynamic> jsonSerialization) {
    return RuleManualTaskModel(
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
      duration: jsonSerialization['duration'] as int?,
      ramps: jsonSerialization['ramps'] as int?,
    );
  }

  static final t = RuleManualTaskModelTable();

  static const db = RuleManualTaskModelRepository._();

  @override
  int? id;

  _i2.AutomationRule? rule;

  List<_i3.SensorTriggerOption>? relayOptions;

  int? duration;

  int? ramps;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [RuleManualTaskModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RuleManualTaskModel copyWith({
    int? id,
    _i2.AutomationRule? rule,
    List<_i3.SensorTriggerOption>? relayOptions,
    int? duration,
    int? ramps,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RuleManualTaskModel',
      if (id != null) 'id': id,
      if (rule != null) 'rule': rule?.toJson(),
      if (relayOptions != null)
        'relayOptions': relayOptions?.toJson(valueToJson: (v) => v.toJson()),
      if (duration != null) 'duration': duration,
      if (ramps != null) 'ramps': ramps,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RuleManualTaskModel',
      if (id != null) 'id': id,
      if (rule != null) 'rule': rule?.toJsonForProtocol(),
      if (relayOptions != null)
        'relayOptions': relayOptions?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
      if (duration != null) 'duration': duration,
      if (ramps != null) 'ramps': ramps,
    };
  }

  static RuleManualTaskModelInclude include({_i2.AutomationRuleInclude? rule}) {
    return RuleManualTaskModelInclude._(rule: rule);
  }

  static RuleManualTaskModelIncludeList includeList({
    _i1.WhereExpressionBuilder<RuleManualTaskModelTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RuleManualTaskModelTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RuleManualTaskModelTable>? orderByList,
    RuleManualTaskModelInclude? include,
  }) {
    return RuleManualTaskModelIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RuleManualTaskModel.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(RuleManualTaskModel.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RuleManualTaskModelImpl extends RuleManualTaskModel {
  _RuleManualTaskModelImpl({
    int? id,
    _i2.AutomationRule? rule,
    List<_i3.SensorTriggerOption>? relayOptions,
    int? duration,
    int? ramps,
  }) : super._(
         id: id,
         rule: rule,
         relayOptions: relayOptions,
         duration: duration,
         ramps: ramps,
       );

  /// Returns a shallow copy of this [RuleManualTaskModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RuleManualTaskModel copyWith({
    Object? id = _Undefined,
    Object? rule = _Undefined,
    Object? relayOptions = _Undefined,
    Object? duration = _Undefined,
    Object? ramps = _Undefined,
  }) {
    return RuleManualTaskModel(
      id: id is int? ? id : this.id,
      rule: rule is _i2.AutomationRule? ? rule : this.rule?.copyWith(),
      relayOptions: relayOptions is List<_i3.SensorTriggerOption>?
          ? relayOptions
          : this.relayOptions?.map((e0) => e0.copyWith()).toList(),
      duration: duration is int? ? duration : this.duration,
      ramps: ramps is int? ? ramps : this.ramps,
    );
  }
}

class RuleManualTaskModelUpdateTable
    extends _i1.UpdateTable<RuleManualTaskModelTable> {
  RuleManualTaskModelUpdateTable(super.table);

  _i1.ColumnValue<List<_i3.SensorTriggerOption>, List<_i3.SensorTriggerOption>>
  relayOptions(List<_i3.SensorTriggerOption>? value) => _i1.ColumnValue(
    table.relayOptions,
    value,
  );

  _i1.ColumnValue<int, int> duration(int? value) => _i1.ColumnValue(
    table.duration,
    value,
  );

  _i1.ColumnValue<int, int> ramps(int? value) => _i1.ColumnValue(
    table.ramps,
    value,
  );
}

class RuleManualTaskModelTable extends _i1.Table<int?> {
  RuleManualTaskModelTable({super.tableRelation})
    : super(tableName: 'rule_manual_task_model') {
    updateTable = RuleManualTaskModelUpdateTable(this);
    relayOptions = _i1.ColumnSerializable<List<_i3.SensorTriggerOption>>(
      'relayOptions',
      this,
    );
    duration = _i1.ColumnInt(
      'duration',
      this,
    );
    ramps = _i1.ColumnInt(
      'ramps',
      this,
    );
  }

  late final RuleManualTaskModelUpdateTable updateTable;

  _i2.AutomationRuleTable? _rule;

  late final _i1.ColumnSerializable<List<_i3.SensorTriggerOption>> relayOptions;

  late final _i1.ColumnInt duration;

  late final _i1.ColumnInt ramps;

  _i2.AutomationRuleTable get rule {
    if (_rule != null) return _rule!;
    _rule = _i1.createRelationTable(
      relationFieldName: 'rule',
      field: RuleManualTaskModel.t.id,
      foreignField: _i2.AutomationRule.t.manualTaskId,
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
    duration,
    ramps,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'rule') {
      return rule;
    }
    return null;
  }
}

class RuleManualTaskModelInclude extends _i1.IncludeObject {
  RuleManualTaskModelInclude._({_i2.AutomationRuleInclude? rule}) {
    _rule = rule;
  }

  _i2.AutomationRuleInclude? _rule;

  @override
  Map<String, _i1.Include?> get includes => {'rule': _rule};

  @override
  _i1.Table<int?> get table => RuleManualTaskModel.t;
}

class RuleManualTaskModelIncludeList extends _i1.IncludeList {
  RuleManualTaskModelIncludeList._({
    _i1.WhereExpressionBuilder<RuleManualTaskModelTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RuleManualTaskModel.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => RuleManualTaskModel.t;
}

class RuleManualTaskModelRepository {
  const RuleManualTaskModelRepository._();

  final attachRow = const RuleManualTaskModelAttachRowRepository._();

  final detachRow = const RuleManualTaskModelDetachRowRepository._();

  /// Returns a list of [RuleManualTaskModel]s matching the given query parameters.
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
  Future<List<RuleManualTaskModel>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<RuleManualTaskModelTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RuleManualTaskModelTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RuleManualTaskModelTable>? orderByList,
    _i1.Transaction? transaction,
    RuleManualTaskModelInclude? include,
  }) async {
    return session.db.find<RuleManualTaskModel>(
      where: where?.call(RuleManualTaskModel.t),
      orderBy: orderBy?.call(RuleManualTaskModel.t),
      orderByList: orderByList?.call(RuleManualTaskModel.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [RuleManualTaskModel] matching the given query parameters.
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
  Future<RuleManualTaskModel?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<RuleManualTaskModelTable>? where,
    int? offset,
    _i1.OrderByBuilder<RuleManualTaskModelTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RuleManualTaskModelTable>? orderByList,
    _i1.Transaction? transaction,
    RuleManualTaskModelInclude? include,
  }) async {
    return session.db.findFirstRow<RuleManualTaskModel>(
      where: where?.call(RuleManualTaskModel.t),
      orderBy: orderBy?.call(RuleManualTaskModel.t),
      orderByList: orderByList?.call(RuleManualTaskModel.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [RuleManualTaskModel] by its [id] or null if no such row exists.
  Future<RuleManualTaskModel?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    RuleManualTaskModelInclude? include,
  }) async {
    return session.db.findById<RuleManualTaskModel>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [RuleManualTaskModel]s in the list and returns the inserted rows.
  ///
  /// The returned [RuleManualTaskModel]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<RuleManualTaskModel>> insert(
    _i1.Session session,
    List<RuleManualTaskModel> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<RuleManualTaskModel>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [RuleManualTaskModel] and returns the inserted row.
  ///
  /// The returned [RuleManualTaskModel] will have its `id` field set.
  Future<RuleManualTaskModel> insertRow(
    _i1.Session session,
    RuleManualTaskModel row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<RuleManualTaskModel>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [RuleManualTaskModel]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<RuleManualTaskModel>> update(
    _i1.Session session,
    List<RuleManualTaskModel> rows, {
    _i1.ColumnSelections<RuleManualTaskModelTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<RuleManualTaskModel>(
      rows,
      columns: columns?.call(RuleManualTaskModel.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RuleManualTaskModel]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RuleManualTaskModel> updateRow(
    _i1.Session session,
    RuleManualTaskModel row, {
    _i1.ColumnSelections<RuleManualTaskModelTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<RuleManualTaskModel>(
      row,
      columns: columns?.call(RuleManualTaskModel.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RuleManualTaskModel] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RuleManualTaskModel?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<RuleManualTaskModelUpdateTable>
    columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<RuleManualTaskModel>(
      id,
      columnValues: columnValues(RuleManualTaskModel.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RuleManualTaskModel]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<RuleManualTaskModel>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<RuleManualTaskModelUpdateTable>
    columnValues,
    required _i1.WhereExpressionBuilder<RuleManualTaskModelTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RuleManualTaskModelTable>? orderBy,
    _i1.OrderByListBuilder<RuleManualTaskModelTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<RuleManualTaskModel>(
      columnValues: columnValues(RuleManualTaskModel.t.updateTable),
      where: where(RuleManualTaskModel.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RuleManualTaskModel.t),
      orderByList: orderByList?.call(RuleManualTaskModel.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [RuleManualTaskModel]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<RuleManualTaskModel>> delete(
    _i1.Session session,
    List<RuleManualTaskModel> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<RuleManualTaskModel>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [RuleManualTaskModel].
  Future<RuleManualTaskModel> deleteRow(
    _i1.Session session,
    RuleManualTaskModel row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RuleManualTaskModel>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<RuleManualTaskModel>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<RuleManualTaskModelTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<RuleManualTaskModel>(
      where: where(RuleManualTaskModel.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<RuleManualTaskModelTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<RuleManualTaskModel>(
      where: where?.call(RuleManualTaskModel.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class RuleManualTaskModelAttachRowRepository {
  const RuleManualTaskModelAttachRowRepository._();

  /// Creates a relation between the given [RuleManualTaskModel] and [AutomationRule]
  /// by setting the [RuleManualTaskModel]'s foreign key `id` to refer to the [AutomationRule].
  Future<void> rule(
    _i1.Session session,
    RuleManualTaskModel ruleManualTaskModel,
    _i2.AutomationRule rule, {
    _i1.Transaction? transaction,
  }) async {
    if (rule.id == null) {
      throw ArgumentError.notNull('rule.id');
    }
    if (ruleManualTaskModel.id == null) {
      throw ArgumentError.notNull('ruleManualTaskModel.id');
    }

    var $rule = rule.copyWith(manualTaskId: ruleManualTaskModel.id);
    await session.db.updateRow<_i2.AutomationRule>(
      $rule,
      columns: [_i2.AutomationRule.t.manualTaskId],
      transaction: transaction,
    );
  }
}

class RuleManualTaskModelDetachRowRepository {
  const RuleManualTaskModelDetachRowRepository._();

  /// Detaches the relation between this [RuleManualTaskModel] and the [AutomationRule] set in `rule`
  /// by setting the [RuleManualTaskModel]'s foreign key `id` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> rule(
    _i1.Session session,
    RuleManualTaskModel ruleManualTaskModel, {
    _i1.Transaction? transaction,
  }) async {
    var $rule = ruleManualTaskModel.rule;

    if ($rule == null) {
      throw ArgumentError.notNull('ruleManualTaskModel.rule');
    }
    if ($rule.id == null) {
      throw ArgumentError.notNull('ruleManualTaskModel.rule.id');
    }
    if (ruleManualTaskModel.id == null) {
      throw ArgumentError.notNull('ruleManualTaskModel.id');
    }

    var $$rule = $rule.copyWith(manualTaskId: null);
    await session.db.updateRow<_i2.AutomationRule>(
      $$rule,
      columns: [_i2.AutomationRule.t.manualTaskId],
      transaction: transaction,
    );
  }
}
