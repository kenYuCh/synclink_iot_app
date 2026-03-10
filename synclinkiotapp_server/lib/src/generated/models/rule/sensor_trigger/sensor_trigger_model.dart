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
import '../../../models/rule/sensor_trigger/threshold_operator.dart' as _i4;
import 'package:synclinkiotapp_server/src/generated/protocol.dart' as _i5;

abstract class RuleSensorTriggerModel
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  RuleSensorTriggerModel._({
    this.id,
    this.rule,
    required this.sensorOptions,
    required this.aboveOp,
    this.aboveThreshold,
    this.aboveThresholdMin,
    this.aboveThresholdMax,
    this.aboveRelayOptions,
    required this.underOp,
    this.underThreshold,
    this.underThresholdMin,
    this.underThresholdMax,
    this.underRelayOptions,
  });

  factory RuleSensorTriggerModel({
    int? id,
    _i2.AutomationRule? rule,
    required _i3.SensorTriggerOption sensorOptions,
    required _i4.ThresholdOperatorOption aboveOp,
    double? aboveThreshold,
    double? aboveThresholdMin,
    double? aboveThresholdMax,
    List<_i3.SensorTriggerOption>? aboveRelayOptions,
    required _i4.ThresholdOperatorOption underOp,
    double? underThreshold,
    double? underThresholdMin,
    double? underThresholdMax,
    List<_i3.SensorTriggerOption>? underRelayOptions,
  }) = _RuleSensorTriggerModelImpl;

  factory RuleSensorTriggerModel.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return RuleSensorTriggerModel(
      id: jsonSerialization['id'] as int?,
      rule: jsonSerialization['rule'] == null
          ? null
          : _i5.Protocol().deserialize<_i2.AutomationRule>(
              jsonSerialization['rule'],
            ),
      sensorOptions: _i5.Protocol().deserialize<_i3.SensorTriggerOption>(
        jsonSerialization['sensorOptions'],
      ),
      aboveOp: _i5.Protocol().deserialize<_i4.ThresholdOperatorOption>(
        jsonSerialization['aboveOp'],
      ),
      aboveThreshold: (jsonSerialization['aboveThreshold'] as num?)?.toDouble(),
      aboveThresholdMin: (jsonSerialization['aboveThresholdMin'] as num?)
          ?.toDouble(),
      aboveThresholdMax: (jsonSerialization['aboveThresholdMax'] as num?)
          ?.toDouble(),
      aboveRelayOptions: jsonSerialization['aboveRelayOptions'] == null
          ? null
          : _i5.Protocol().deserialize<List<_i3.SensorTriggerOption>>(
              jsonSerialization['aboveRelayOptions'],
            ),
      underOp: _i5.Protocol().deserialize<_i4.ThresholdOperatorOption>(
        jsonSerialization['underOp'],
      ),
      underThreshold: (jsonSerialization['underThreshold'] as num?)?.toDouble(),
      underThresholdMin: (jsonSerialization['underThresholdMin'] as num?)
          ?.toDouble(),
      underThresholdMax: (jsonSerialization['underThresholdMax'] as num?)
          ?.toDouble(),
      underRelayOptions: jsonSerialization['underRelayOptions'] == null
          ? null
          : _i5.Protocol().deserialize<List<_i3.SensorTriggerOption>>(
              jsonSerialization['underRelayOptions'],
            ),
    );
  }

  static final t = RuleSensorTriggerModelTable();

  static const db = RuleSensorTriggerModelRepository._();

  @override
  int? id;

  _i2.AutomationRule? rule;

  _i3.SensorTriggerOption sensorOptions;

  _i4.ThresholdOperatorOption aboveOp;

  double? aboveThreshold;

  double? aboveThresholdMin;

  double? aboveThresholdMax;

  List<_i3.SensorTriggerOption>? aboveRelayOptions;

  _i4.ThresholdOperatorOption underOp;

  double? underThreshold;

  double? underThresholdMin;

  double? underThresholdMax;

  List<_i3.SensorTriggerOption>? underRelayOptions;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [RuleSensorTriggerModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RuleSensorTriggerModel copyWith({
    int? id,
    _i2.AutomationRule? rule,
    _i3.SensorTriggerOption? sensorOptions,
    _i4.ThresholdOperatorOption? aboveOp,
    double? aboveThreshold,
    double? aboveThresholdMin,
    double? aboveThresholdMax,
    List<_i3.SensorTriggerOption>? aboveRelayOptions,
    _i4.ThresholdOperatorOption? underOp,
    double? underThreshold,
    double? underThresholdMin,
    double? underThresholdMax,
    List<_i3.SensorTriggerOption>? underRelayOptions,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RuleSensorTriggerModel',
      if (id != null) 'id': id,
      if (rule != null) 'rule': rule?.toJson(),
      'sensorOptions': sensorOptions.toJson(),
      'aboveOp': aboveOp.toJson(),
      if (aboveThreshold != null) 'aboveThreshold': aboveThreshold,
      if (aboveThresholdMin != null) 'aboveThresholdMin': aboveThresholdMin,
      if (aboveThresholdMax != null) 'aboveThresholdMax': aboveThresholdMax,
      if (aboveRelayOptions != null)
        'aboveRelayOptions': aboveRelayOptions?.toJson(
          valueToJson: (v) => v.toJson(),
        ),
      'underOp': underOp.toJson(),
      if (underThreshold != null) 'underThreshold': underThreshold,
      if (underThresholdMin != null) 'underThresholdMin': underThresholdMin,
      if (underThresholdMax != null) 'underThresholdMax': underThresholdMax,
      if (underRelayOptions != null)
        'underRelayOptions': underRelayOptions?.toJson(
          valueToJson: (v) => v.toJson(),
        ),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RuleSensorTriggerModel',
      if (id != null) 'id': id,
      if (rule != null) 'rule': rule?.toJsonForProtocol(),
      'sensorOptions': sensorOptions.toJsonForProtocol(),
      'aboveOp': aboveOp.toJsonForProtocol(),
      if (aboveThreshold != null) 'aboveThreshold': aboveThreshold,
      if (aboveThresholdMin != null) 'aboveThresholdMin': aboveThresholdMin,
      if (aboveThresholdMax != null) 'aboveThresholdMax': aboveThresholdMax,
      if (aboveRelayOptions != null)
        'aboveRelayOptions': aboveRelayOptions?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
      'underOp': underOp.toJsonForProtocol(),
      if (underThreshold != null) 'underThreshold': underThreshold,
      if (underThresholdMin != null) 'underThresholdMin': underThresholdMin,
      if (underThresholdMax != null) 'underThresholdMax': underThresholdMax,
      if (underRelayOptions != null)
        'underRelayOptions': underRelayOptions?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
    };
  }

  static RuleSensorTriggerModelInclude include({
    _i2.AutomationRuleInclude? rule,
  }) {
    return RuleSensorTriggerModelInclude._(rule: rule);
  }

  static RuleSensorTriggerModelIncludeList includeList({
    _i1.WhereExpressionBuilder<RuleSensorTriggerModelTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RuleSensorTriggerModelTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RuleSensorTriggerModelTable>? orderByList,
    RuleSensorTriggerModelInclude? include,
  }) {
    return RuleSensorTriggerModelIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RuleSensorTriggerModel.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(RuleSensorTriggerModel.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RuleSensorTriggerModelImpl extends RuleSensorTriggerModel {
  _RuleSensorTriggerModelImpl({
    int? id,
    _i2.AutomationRule? rule,
    required _i3.SensorTriggerOption sensorOptions,
    required _i4.ThresholdOperatorOption aboveOp,
    double? aboveThreshold,
    double? aboveThresholdMin,
    double? aboveThresholdMax,
    List<_i3.SensorTriggerOption>? aboveRelayOptions,
    required _i4.ThresholdOperatorOption underOp,
    double? underThreshold,
    double? underThresholdMin,
    double? underThresholdMax,
    List<_i3.SensorTriggerOption>? underRelayOptions,
  }) : super._(
         id: id,
         rule: rule,
         sensorOptions: sensorOptions,
         aboveOp: aboveOp,
         aboveThreshold: aboveThreshold,
         aboveThresholdMin: aboveThresholdMin,
         aboveThresholdMax: aboveThresholdMax,
         aboveRelayOptions: aboveRelayOptions,
         underOp: underOp,
         underThreshold: underThreshold,
         underThresholdMin: underThresholdMin,
         underThresholdMax: underThresholdMax,
         underRelayOptions: underRelayOptions,
       );

  /// Returns a shallow copy of this [RuleSensorTriggerModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RuleSensorTriggerModel copyWith({
    Object? id = _Undefined,
    Object? rule = _Undefined,
    _i3.SensorTriggerOption? sensorOptions,
    _i4.ThresholdOperatorOption? aboveOp,
    Object? aboveThreshold = _Undefined,
    Object? aboveThresholdMin = _Undefined,
    Object? aboveThresholdMax = _Undefined,
    Object? aboveRelayOptions = _Undefined,
    _i4.ThresholdOperatorOption? underOp,
    Object? underThreshold = _Undefined,
    Object? underThresholdMin = _Undefined,
    Object? underThresholdMax = _Undefined,
    Object? underRelayOptions = _Undefined,
  }) {
    return RuleSensorTriggerModel(
      id: id is int? ? id : this.id,
      rule: rule is _i2.AutomationRule? ? rule : this.rule?.copyWith(),
      sensorOptions: sensorOptions ?? this.sensorOptions.copyWith(),
      aboveOp: aboveOp ?? this.aboveOp.copyWith(),
      aboveThreshold: aboveThreshold is double?
          ? aboveThreshold
          : this.aboveThreshold,
      aboveThresholdMin: aboveThresholdMin is double?
          ? aboveThresholdMin
          : this.aboveThresholdMin,
      aboveThresholdMax: aboveThresholdMax is double?
          ? aboveThresholdMax
          : this.aboveThresholdMax,
      aboveRelayOptions: aboveRelayOptions is List<_i3.SensorTriggerOption>?
          ? aboveRelayOptions
          : this.aboveRelayOptions?.map((e0) => e0.copyWith()).toList(),
      underOp: underOp ?? this.underOp.copyWith(),
      underThreshold: underThreshold is double?
          ? underThreshold
          : this.underThreshold,
      underThresholdMin: underThresholdMin is double?
          ? underThresholdMin
          : this.underThresholdMin,
      underThresholdMax: underThresholdMax is double?
          ? underThresholdMax
          : this.underThresholdMax,
      underRelayOptions: underRelayOptions is List<_i3.SensorTriggerOption>?
          ? underRelayOptions
          : this.underRelayOptions?.map((e0) => e0.copyWith()).toList(),
    );
  }
}

class RuleSensorTriggerModelUpdateTable
    extends _i1.UpdateTable<RuleSensorTriggerModelTable> {
  RuleSensorTriggerModelUpdateTable(super.table);

  _i1.ColumnValue<_i3.SensorTriggerOption, _i3.SensorTriggerOption>
  sensorOptions(_i3.SensorTriggerOption value) => _i1.ColumnValue(
    table.sensorOptions,
    value,
  );

  _i1.ColumnValue<_i4.ThresholdOperatorOption, _i4.ThresholdOperatorOption>
  aboveOp(_i4.ThresholdOperatorOption value) => _i1.ColumnValue(
    table.aboveOp,
    value,
  );

  _i1.ColumnValue<double, double> aboveThreshold(double? value) =>
      _i1.ColumnValue(
        table.aboveThreshold,
        value,
      );

  _i1.ColumnValue<double, double> aboveThresholdMin(double? value) =>
      _i1.ColumnValue(
        table.aboveThresholdMin,
        value,
      );

  _i1.ColumnValue<double, double> aboveThresholdMax(double? value) =>
      _i1.ColumnValue(
        table.aboveThresholdMax,
        value,
      );

  _i1.ColumnValue<List<_i3.SensorTriggerOption>, List<_i3.SensorTriggerOption>>
  aboveRelayOptions(List<_i3.SensorTriggerOption>? value) => _i1.ColumnValue(
    table.aboveRelayOptions,
    value,
  );

  _i1.ColumnValue<_i4.ThresholdOperatorOption, _i4.ThresholdOperatorOption>
  underOp(_i4.ThresholdOperatorOption value) => _i1.ColumnValue(
    table.underOp,
    value,
  );

  _i1.ColumnValue<double, double> underThreshold(double? value) =>
      _i1.ColumnValue(
        table.underThreshold,
        value,
      );

  _i1.ColumnValue<double, double> underThresholdMin(double? value) =>
      _i1.ColumnValue(
        table.underThresholdMin,
        value,
      );

  _i1.ColumnValue<double, double> underThresholdMax(double? value) =>
      _i1.ColumnValue(
        table.underThresholdMax,
        value,
      );

  _i1.ColumnValue<List<_i3.SensorTriggerOption>, List<_i3.SensorTriggerOption>>
  underRelayOptions(List<_i3.SensorTriggerOption>? value) => _i1.ColumnValue(
    table.underRelayOptions,
    value,
  );
}

class RuleSensorTriggerModelTable extends _i1.Table<int?> {
  RuleSensorTriggerModelTable({super.tableRelation})
    : super(tableName: 'rule_sensor_trigger_model') {
    updateTable = RuleSensorTriggerModelUpdateTable(this);
    sensorOptions = _i1.ColumnSerializable<_i3.SensorTriggerOption>(
      'sensorOptions',
      this,
    );
    aboveOp = _i1.ColumnSerializable<_i4.ThresholdOperatorOption>(
      'aboveOp',
      this,
    );
    aboveThreshold = _i1.ColumnDouble(
      'aboveThreshold',
      this,
    );
    aboveThresholdMin = _i1.ColumnDouble(
      'aboveThresholdMin',
      this,
    );
    aboveThresholdMax = _i1.ColumnDouble(
      'aboveThresholdMax',
      this,
    );
    aboveRelayOptions = _i1.ColumnSerializable<List<_i3.SensorTriggerOption>>(
      'aboveRelayOptions',
      this,
    );
    underOp = _i1.ColumnSerializable<_i4.ThresholdOperatorOption>(
      'underOp',
      this,
    );
    underThreshold = _i1.ColumnDouble(
      'underThreshold',
      this,
    );
    underThresholdMin = _i1.ColumnDouble(
      'underThresholdMin',
      this,
    );
    underThresholdMax = _i1.ColumnDouble(
      'underThresholdMax',
      this,
    );
    underRelayOptions = _i1.ColumnSerializable<List<_i3.SensorTriggerOption>>(
      'underRelayOptions',
      this,
    );
  }

  late final RuleSensorTriggerModelUpdateTable updateTable;

  _i2.AutomationRuleTable? _rule;

  late final _i1.ColumnSerializable<_i3.SensorTriggerOption> sensorOptions;

  late final _i1.ColumnSerializable<_i4.ThresholdOperatorOption> aboveOp;

  late final _i1.ColumnDouble aboveThreshold;

  late final _i1.ColumnDouble aboveThresholdMin;

  late final _i1.ColumnDouble aboveThresholdMax;

  late final _i1.ColumnSerializable<List<_i3.SensorTriggerOption>>
  aboveRelayOptions;

  late final _i1.ColumnSerializable<_i4.ThresholdOperatorOption> underOp;

  late final _i1.ColumnDouble underThreshold;

  late final _i1.ColumnDouble underThresholdMin;

  late final _i1.ColumnDouble underThresholdMax;

  late final _i1.ColumnSerializable<List<_i3.SensorTriggerOption>>
  underRelayOptions;

  _i2.AutomationRuleTable get rule {
    if (_rule != null) return _rule!;
    _rule = _i1.createRelationTable(
      relationFieldName: 'rule',
      field: RuleSensorTriggerModel.t.id,
      foreignField: _i2.AutomationRule.t.sensorTriggerId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.AutomationRuleTable(tableRelation: foreignTableRelation),
    );
    return _rule!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    sensorOptions,
    aboveOp,
    aboveThreshold,
    aboveThresholdMin,
    aboveThresholdMax,
    aboveRelayOptions,
    underOp,
    underThreshold,
    underThresholdMin,
    underThresholdMax,
    underRelayOptions,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'rule') {
      return rule;
    }
    return null;
  }
}

class RuleSensorTriggerModelInclude extends _i1.IncludeObject {
  RuleSensorTriggerModelInclude._({_i2.AutomationRuleInclude? rule}) {
    _rule = rule;
  }

  _i2.AutomationRuleInclude? _rule;

  @override
  Map<String, _i1.Include?> get includes => {'rule': _rule};

  @override
  _i1.Table<int?> get table => RuleSensorTriggerModel.t;
}

class RuleSensorTriggerModelIncludeList extends _i1.IncludeList {
  RuleSensorTriggerModelIncludeList._({
    _i1.WhereExpressionBuilder<RuleSensorTriggerModelTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RuleSensorTriggerModel.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => RuleSensorTriggerModel.t;
}

class RuleSensorTriggerModelRepository {
  const RuleSensorTriggerModelRepository._();

  final attachRow = const RuleSensorTriggerModelAttachRowRepository._();

  final detachRow = const RuleSensorTriggerModelDetachRowRepository._();

  /// Returns a list of [RuleSensorTriggerModel]s matching the given query parameters.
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
  Future<List<RuleSensorTriggerModel>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<RuleSensorTriggerModelTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RuleSensorTriggerModelTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RuleSensorTriggerModelTable>? orderByList,
    _i1.Transaction? transaction,
    RuleSensorTriggerModelInclude? include,
  }) async {
    return session.db.find<RuleSensorTriggerModel>(
      where: where?.call(RuleSensorTriggerModel.t),
      orderBy: orderBy?.call(RuleSensorTriggerModel.t),
      orderByList: orderByList?.call(RuleSensorTriggerModel.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [RuleSensorTriggerModel] matching the given query parameters.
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
  Future<RuleSensorTriggerModel?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<RuleSensorTriggerModelTable>? where,
    int? offset,
    _i1.OrderByBuilder<RuleSensorTriggerModelTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RuleSensorTriggerModelTable>? orderByList,
    _i1.Transaction? transaction,
    RuleSensorTriggerModelInclude? include,
  }) async {
    return session.db.findFirstRow<RuleSensorTriggerModel>(
      where: where?.call(RuleSensorTriggerModel.t),
      orderBy: orderBy?.call(RuleSensorTriggerModel.t),
      orderByList: orderByList?.call(RuleSensorTriggerModel.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [RuleSensorTriggerModel] by its [id] or null if no such row exists.
  Future<RuleSensorTriggerModel?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    RuleSensorTriggerModelInclude? include,
  }) async {
    return session.db.findById<RuleSensorTriggerModel>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [RuleSensorTriggerModel]s in the list and returns the inserted rows.
  ///
  /// The returned [RuleSensorTriggerModel]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<RuleSensorTriggerModel>> insert(
    _i1.Session session,
    List<RuleSensorTriggerModel> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<RuleSensorTriggerModel>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [RuleSensorTriggerModel] and returns the inserted row.
  ///
  /// The returned [RuleSensorTriggerModel] will have its `id` field set.
  Future<RuleSensorTriggerModel> insertRow(
    _i1.Session session,
    RuleSensorTriggerModel row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<RuleSensorTriggerModel>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [RuleSensorTriggerModel]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<RuleSensorTriggerModel>> update(
    _i1.Session session,
    List<RuleSensorTriggerModel> rows, {
    _i1.ColumnSelections<RuleSensorTriggerModelTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<RuleSensorTriggerModel>(
      rows,
      columns: columns?.call(RuleSensorTriggerModel.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RuleSensorTriggerModel]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RuleSensorTriggerModel> updateRow(
    _i1.Session session,
    RuleSensorTriggerModel row, {
    _i1.ColumnSelections<RuleSensorTriggerModelTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<RuleSensorTriggerModel>(
      row,
      columns: columns?.call(RuleSensorTriggerModel.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RuleSensorTriggerModel] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RuleSensorTriggerModel?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<RuleSensorTriggerModelUpdateTable>
    columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<RuleSensorTriggerModel>(
      id,
      columnValues: columnValues(RuleSensorTriggerModel.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RuleSensorTriggerModel]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<RuleSensorTriggerModel>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<RuleSensorTriggerModelUpdateTable>
    columnValues,
    required _i1.WhereExpressionBuilder<RuleSensorTriggerModelTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RuleSensorTriggerModelTable>? orderBy,
    _i1.OrderByListBuilder<RuleSensorTriggerModelTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<RuleSensorTriggerModel>(
      columnValues: columnValues(RuleSensorTriggerModel.t.updateTable),
      where: where(RuleSensorTriggerModel.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RuleSensorTriggerModel.t),
      orderByList: orderByList?.call(RuleSensorTriggerModel.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [RuleSensorTriggerModel]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<RuleSensorTriggerModel>> delete(
    _i1.Session session,
    List<RuleSensorTriggerModel> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<RuleSensorTriggerModel>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [RuleSensorTriggerModel].
  Future<RuleSensorTriggerModel> deleteRow(
    _i1.Session session,
    RuleSensorTriggerModel row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RuleSensorTriggerModel>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<RuleSensorTriggerModel>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<RuleSensorTriggerModelTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<RuleSensorTriggerModel>(
      where: where(RuleSensorTriggerModel.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<RuleSensorTriggerModelTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<RuleSensorTriggerModel>(
      where: where?.call(RuleSensorTriggerModel.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class RuleSensorTriggerModelAttachRowRepository {
  const RuleSensorTriggerModelAttachRowRepository._();

  /// Creates a relation between the given [RuleSensorTriggerModel] and [AutomationRule]
  /// by setting the [RuleSensorTriggerModel]'s foreign key `id` to refer to the [AutomationRule].
  Future<void> rule(
    _i1.Session session,
    RuleSensorTriggerModel ruleSensorTriggerModel,
    _i2.AutomationRule rule, {
    _i1.Transaction? transaction,
  }) async {
    if (rule.id == null) {
      throw ArgumentError.notNull('rule.id');
    }
    if (ruleSensorTriggerModel.id == null) {
      throw ArgumentError.notNull('ruleSensorTriggerModel.id');
    }

    var $rule = rule.copyWith(sensorTriggerId: ruleSensorTriggerModel.id);
    await session.db.updateRow<_i2.AutomationRule>(
      $rule,
      columns: [_i2.AutomationRule.t.sensorTriggerId],
      transaction: transaction,
    );
  }
}

class RuleSensorTriggerModelDetachRowRepository {
  const RuleSensorTriggerModelDetachRowRepository._();

  /// Detaches the relation between this [RuleSensorTriggerModel] and the [AutomationRule] set in `rule`
  /// by setting the [RuleSensorTriggerModel]'s foreign key `id` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> rule(
    _i1.Session session,
    RuleSensorTriggerModel ruleSensorTriggerModel, {
    _i1.Transaction? transaction,
  }) async {
    var $rule = ruleSensorTriggerModel.rule;

    if ($rule == null) {
      throw ArgumentError.notNull('ruleSensorTriggerModel.rule');
    }
    if ($rule.id == null) {
      throw ArgumentError.notNull('ruleSensorTriggerModel.rule.id');
    }
    if (ruleSensorTriggerModel.id == null) {
      throw ArgumentError.notNull('ruleSensorTriggerModel.id');
    }

    var $$rule = $rule.copyWith(sensorTriggerId: null);
    await session.db.updateRow<_i2.AutomationRule>(
      $$rule,
      columns: [_i2.AutomationRule.t.sensorTriggerId],
      transaction: transaction,
    );
  }
}
