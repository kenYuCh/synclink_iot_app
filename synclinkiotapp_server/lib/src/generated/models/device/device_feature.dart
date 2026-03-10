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
import '../../models/device/device_deature_type.dart' as _i2;

abstract class DeviceFeatureName
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  DeviceFeatureName._({
    this.id,
    required this.name,
    required this.unit,
    required this.type,
    this.label,
    required this.featureType,
    double? min,
    double? max,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : min = min ?? 0.0,
       max = max ?? 1000.0,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory DeviceFeatureName({
    int? id,
    required String name,
    required String unit,
    required String type,
    String? label,
    required _i2.DeviceFeatureType featureType,
    double? min,
    double? max,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _DeviceFeatureNameImpl;

  factory DeviceFeatureName.fromJson(Map<String, dynamic> jsonSerialization) {
    return DeviceFeatureName(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      unit: jsonSerialization['unit'] as String,
      type: jsonSerialization['type'] as String,
      label: jsonSerialization['label'] as String?,
      featureType: _i2.DeviceFeatureType.fromJson(
        (jsonSerialization['featureType'] as String),
      ),
      min: (jsonSerialization['min'] as num?)?.toDouble(),
      max: (jsonSerialization['max'] as num?)?.toDouble(),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = DeviceFeatureNameTable();

  static const db = DeviceFeatureNameRepository._();

  @override
  int? id;

  String name;

  String unit;

  String type;

  String? label;

  _i2.DeviceFeatureType featureType;

  double? min;

  double? max;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [DeviceFeatureName]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  DeviceFeatureName copyWith({
    int? id,
    String? name,
    String? unit,
    String? type,
    String? label,
    _i2.DeviceFeatureType? featureType,
    double? min,
    double? max,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DeviceFeatureName',
      if (id != null) 'id': id,
      'name': name,
      'unit': unit,
      'type': type,
      if (label != null) 'label': label,
      'featureType': featureType.toJson(),
      if (min != null) 'min': min,
      if (max != null) 'max': max,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DeviceFeatureName',
      if (id != null) 'id': id,
      'name': name,
      'unit': unit,
      'type': type,
      if (label != null) 'label': label,
      'featureType': featureType.toJson(),
      if (min != null) 'min': min,
      if (max != null) 'max': max,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static DeviceFeatureNameInclude include() {
    return DeviceFeatureNameInclude._();
  }

  static DeviceFeatureNameIncludeList includeList({
    _i1.WhereExpressionBuilder<DeviceFeatureNameTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<DeviceFeatureNameTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<DeviceFeatureNameTable>? orderByList,
    DeviceFeatureNameInclude? include,
  }) {
    return DeviceFeatureNameIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DeviceFeatureName.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(DeviceFeatureName.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DeviceFeatureNameImpl extends DeviceFeatureName {
  _DeviceFeatureNameImpl({
    int? id,
    required String name,
    required String unit,
    required String type,
    String? label,
    required _i2.DeviceFeatureType featureType,
    double? min,
    double? max,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         name: name,
         unit: unit,
         type: type,
         label: label,
         featureType: featureType,
         min: min,
         max: max,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [DeviceFeatureName]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  DeviceFeatureName copyWith({
    Object? id = _Undefined,
    String? name,
    String? unit,
    String? type,
    Object? label = _Undefined,
    _i2.DeviceFeatureType? featureType,
    Object? min = _Undefined,
    Object? max = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return DeviceFeatureName(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      unit: unit ?? this.unit,
      type: type ?? this.type,
      label: label is String? ? label : this.label,
      featureType: featureType ?? this.featureType,
      min: min is double? ? min : this.min,
      max: max is double? ? max : this.max,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class DeviceFeatureNameUpdateTable
    extends _i1.UpdateTable<DeviceFeatureNameTable> {
  DeviceFeatureNameUpdateTable(super.table);

  _i1.ColumnValue<String, String> name(String value) => _i1.ColumnValue(
    table.name,
    value,
  );

  _i1.ColumnValue<String, String> unit(String value) => _i1.ColumnValue(
    table.unit,
    value,
  );

  _i1.ColumnValue<String, String> type(String value) => _i1.ColumnValue(
    table.type,
    value,
  );

  _i1.ColumnValue<String, String> label(String? value) => _i1.ColumnValue(
    table.label,
    value,
  );

  _i1.ColumnValue<_i2.DeviceFeatureType, _i2.DeviceFeatureType> featureType(
    _i2.DeviceFeatureType value,
  ) => _i1.ColumnValue(
    table.featureType,
    value,
  );

  _i1.ColumnValue<double, double> min(double? value) => _i1.ColumnValue(
    table.min,
    value,
  );

  _i1.ColumnValue<double, double> max(double? value) => _i1.ColumnValue(
    table.max,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _i1.ColumnValue(
        table.updatedAt,
        value,
      );
}

class DeviceFeatureNameTable extends _i1.Table<int?> {
  DeviceFeatureNameTable({super.tableRelation})
    : super(tableName: 'device_feature_name') {
    updateTable = DeviceFeatureNameUpdateTable(this);
    name = _i1.ColumnString(
      'name',
      this,
    );
    unit = _i1.ColumnString(
      'unit',
      this,
    );
    type = _i1.ColumnString(
      'type',
      this,
    );
    label = _i1.ColumnString(
      'label',
      this,
    );
    featureType = _i1.ColumnEnum(
      'featureType',
      this,
      _i1.EnumSerialization.byName,
    );
    min = _i1.ColumnDouble(
      'min',
      this,
      hasDefault: true,
    );
    max = _i1.ColumnDouble(
      'max',
      this,
      hasDefault: true,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    updatedAt = _i1.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final DeviceFeatureNameUpdateTable updateTable;

  late final _i1.ColumnString name;

  late final _i1.ColumnString unit;

  late final _i1.ColumnString type;

  late final _i1.ColumnString label;

  late final _i1.ColumnEnum<_i2.DeviceFeatureType> featureType;

  late final _i1.ColumnDouble min;

  late final _i1.ColumnDouble max;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    name,
    unit,
    type,
    label,
    featureType,
    min,
    max,
    createdAt,
    updatedAt,
  ];
}

class DeviceFeatureNameInclude extends _i1.IncludeObject {
  DeviceFeatureNameInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => DeviceFeatureName.t;
}

class DeviceFeatureNameIncludeList extends _i1.IncludeList {
  DeviceFeatureNameIncludeList._({
    _i1.WhereExpressionBuilder<DeviceFeatureNameTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DeviceFeatureName.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => DeviceFeatureName.t;
}

class DeviceFeatureNameRepository {
  const DeviceFeatureNameRepository._();

  /// Returns a list of [DeviceFeatureName]s matching the given query parameters.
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
  Future<List<DeviceFeatureName>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<DeviceFeatureNameTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<DeviceFeatureNameTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<DeviceFeatureNameTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<DeviceFeatureName>(
      where: where?.call(DeviceFeatureName.t),
      orderBy: orderBy?.call(DeviceFeatureName.t),
      orderByList: orderByList?.call(DeviceFeatureName.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [DeviceFeatureName] matching the given query parameters.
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
  Future<DeviceFeatureName?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<DeviceFeatureNameTable>? where,
    int? offset,
    _i1.OrderByBuilder<DeviceFeatureNameTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<DeviceFeatureNameTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<DeviceFeatureName>(
      where: where?.call(DeviceFeatureName.t),
      orderBy: orderBy?.call(DeviceFeatureName.t),
      orderByList: orderByList?.call(DeviceFeatureName.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [DeviceFeatureName] by its [id] or null if no such row exists.
  Future<DeviceFeatureName?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<DeviceFeatureName>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [DeviceFeatureName]s in the list and returns the inserted rows.
  ///
  /// The returned [DeviceFeatureName]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<DeviceFeatureName>> insert(
    _i1.Session session,
    List<DeviceFeatureName> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<DeviceFeatureName>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [DeviceFeatureName] and returns the inserted row.
  ///
  /// The returned [DeviceFeatureName] will have its `id` field set.
  Future<DeviceFeatureName> insertRow(
    _i1.Session session,
    DeviceFeatureName row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<DeviceFeatureName>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [DeviceFeatureName]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<DeviceFeatureName>> update(
    _i1.Session session,
    List<DeviceFeatureName> rows, {
    _i1.ColumnSelections<DeviceFeatureNameTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<DeviceFeatureName>(
      rows,
      columns: columns?.call(DeviceFeatureName.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DeviceFeatureName]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DeviceFeatureName> updateRow(
    _i1.Session session,
    DeviceFeatureName row, {
    _i1.ColumnSelections<DeviceFeatureNameTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<DeviceFeatureName>(
      row,
      columns: columns?.call(DeviceFeatureName.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DeviceFeatureName] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DeviceFeatureName?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<DeviceFeatureNameUpdateTable>
    columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<DeviceFeatureName>(
      id,
      columnValues: columnValues(DeviceFeatureName.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DeviceFeatureName]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<DeviceFeatureName>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<DeviceFeatureNameUpdateTable>
    columnValues,
    required _i1.WhereExpressionBuilder<DeviceFeatureNameTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<DeviceFeatureNameTable>? orderBy,
    _i1.OrderByListBuilder<DeviceFeatureNameTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<DeviceFeatureName>(
      columnValues: columnValues(DeviceFeatureName.t.updateTable),
      where: where(DeviceFeatureName.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DeviceFeatureName.t),
      orderByList: orderByList?.call(DeviceFeatureName.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [DeviceFeatureName]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<DeviceFeatureName>> delete(
    _i1.Session session,
    List<DeviceFeatureName> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<DeviceFeatureName>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [DeviceFeatureName].
  Future<DeviceFeatureName> deleteRow(
    _i1.Session session,
    DeviceFeatureName row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DeviceFeatureName>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<DeviceFeatureName>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<DeviceFeatureNameTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<DeviceFeatureName>(
      where: where(DeviceFeatureName.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<DeviceFeatureNameTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<DeviceFeatureName>(
      where: where?.call(DeviceFeatureName.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
