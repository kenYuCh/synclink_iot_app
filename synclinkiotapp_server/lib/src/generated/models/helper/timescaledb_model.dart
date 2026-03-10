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
import '../../models/helper/featureValue.dart' as _i2;
import 'package:synclinkiotapp_server/src/generated/protocol.dart' as _i3;

abstract class DataFeature
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  DataFeature._({
    this.id,
    DateTime? time,
    String? deviceId,
    required this.featureValue,
  }) : time = time ?? DateTime.now(),
       deviceId = deviceId ?? '';

  factory DataFeature({
    int? id,
    DateTime? time,
    String? deviceId,
    required List<_i2.FeatureValue?> featureValue,
  }) = _DataFeatureImpl;

  factory DataFeature.fromJson(Map<String, dynamic> jsonSerialization) {
    return DataFeature(
      id: jsonSerialization['id'] as int?,
      time: jsonSerialization['time'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['time']),
      deviceId: jsonSerialization['deviceId'] as String?,
      featureValue: _i3.Protocol().deserialize<List<_i2.FeatureValue?>>(
        jsonSerialization['featureValue'],
      ),
    );
  }

  static final t = DataFeatureTable();

  static const db = DataFeatureRepository._();

  @override
  int? id;

  DateTime time;

  String? deviceId;

  List<_i2.FeatureValue?> featureValue;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [DataFeature]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  DataFeature copyWith({
    int? id,
    DateTime? time,
    String? deviceId,
    List<_i2.FeatureValue?>? featureValue,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DataFeature',
      if (id != null) 'id': id,
      'time': time.toJson(),
      if (deviceId != null) 'deviceId': deviceId,
      'featureValue': featureValue.toJson(valueToJson: (v) => v?.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DataFeature',
      if (id != null) 'id': id,
      'time': time.toJson(),
      if (deviceId != null) 'deviceId': deviceId,
      'featureValue': featureValue.toJson(
        valueToJson: (v) => v?.toJsonForProtocol(),
      ),
    };
  }

  static DataFeatureInclude include() {
    return DataFeatureInclude._();
  }

  static DataFeatureIncludeList includeList({
    _i1.WhereExpressionBuilder<DataFeatureTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<DataFeatureTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<DataFeatureTable>? orderByList,
    DataFeatureInclude? include,
  }) {
    return DataFeatureIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DataFeature.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(DataFeature.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DataFeatureImpl extends DataFeature {
  _DataFeatureImpl({
    int? id,
    DateTime? time,
    String? deviceId,
    required List<_i2.FeatureValue?> featureValue,
  }) : super._(
         id: id,
         time: time,
         deviceId: deviceId,
         featureValue: featureValue,
       );

  /// Returns a shallow copy of this [DataFeature]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  DataFeature copyWith({
    Object? id = _Undefined,
    DateTime? time,
    Object? deviceId = _Undefined,
    List<_i2.FeatureValue?>? featureValue,
  }) {
    return DataFeature(
      id: id is int? ? id : this.id,
      time: time ?? this.time,
      deviceId: deviceId is String? ? deviceId : this.deviceId,
      featureValue:
          featureValue ??
          this.featureValue.map((e0) => e0?.copyWith()).toList(),
    );
  }
}

class DataFeatureUpdateTable extends _i1.UpdateTable<DataFeatureTable> {
  DataFeatureUpdateTable(super.table);

  _i1.ColumnValue<DateTime, DateTime> time(DateTime value) => _i1.ColumnValue(
    table.time,
    value,
  );

  _i1.ColumnValue<String, String> deviceId(String? value) => _i1.ColumnValue(
    table.deviceId,
    value,
  );

  _i1.ColumnValue<List<_i2.FeatureValue?>, List<_i2.FeatureValue?>>
  featureValue(List<_i2.FeatureValue?> value) => _i1.ColumnValue(
    table.featureValue,
    value,
  );
}

class DataFeatureTable extends _i1.Table<int?> {
  DataFeatureTable({super.tableRelation}) : super(tableName: 'data_feature') {
    updateTable = DataFeatureUpdateTable(this);
    time = _i1.ColumnDateTime(
      'time',
      this,
      hasDefault: true,
    );
    deviceId = _i1.ColumnString(
      'deviceId',
      this,
      hasDefault: true,
    );
    featureValue = _i1.ColumnSerializable<List<_i2.FeatureValue?>>(
      'featureValue',
      this,
    );
  }

  late final DataFeatureUpdateTable updateTable;

  late final _i1.ColumnDateTime time;

  late final _i1.ColumnString deviceId;

  late final _i1.ColumnSerializable<List<_i2.FeatureValue?>> featureValue;

  @override
  List<_i1.Column> get columns => [
    id,
    time,
    deviceId,
    featureValue,
  ];
}

class DataFeatureInclude extends _i1.IncludeObject {
  DataFeatureInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => DataFeature.t;
}

class DataFeatureIncludeList extends _i1.IncludeList {
  DataFeatureIncludeList._({
    _i1.WhereExpressionBuilder<DataFeatureTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DataFeature.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => DataFeature.t;
}

class DataFeatureRepository {
  const DataFeatureRepository._();

  /// Returns a list of [DataFeature]s matching the given query parameters.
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
  Future<List<DataFeature>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<DataFeatureTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<DataFeatureTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<DataFeatureTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<DataFeature>(
      where: where?.call(DataFeature.t),
      orderBy: orderBy?.call(DataFeature.t),
      orderByList: orderByList?.call(DataFeature.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [DataFeature] matching the given query parameters.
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
  Future<DataFeature?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<DataFeatureTable>? where,
    int? offset,
    _i1.OrderByBuilder<DataFeatureTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<DataFeatureTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<DataFeature>(
      where: where?.call(DataFeature.t),
      orderBy: orderBy?.call(DataFeature.t),
      orderByList: orderByList?.call(DataFeature.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [DataFeature] by its [id] or null if no such row exists.
  Future<DataFeature?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<DataFeature>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [DataFeature]s in the list and returns the inserted rows.
  ///
  /// The returned [DataFeature]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<DataFeature>> insert(
    _i1.Session session,
    List<DataFeature> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<DataFeature>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [DataFeature] and returns the inserted row.
  ///
  /// The returned [DataFeature] will have its `id` field set.
  Future<DataFeature> insertRow(
    _i1.Session session,
    DataFeature row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<DataFeature>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [DataFeature]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<DataFeature>> update(
    _i1.Session session,
    List<DataFeature> rows, {
    _i1.ColumnSelections<DataFeatureTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<DataFeature>(
      rows,
      columns: columns?.call(DataFeature.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DataFeature]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DataFeature> updateRow(
    _i1.Session session,
    DataFeature row, {
    _i1.ColumnSelections<DataFeatureTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<DataFeature>(
      row,
      columns: columns?.call(DataFeature.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DataFeature] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DataFeature?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<DataFeatureUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<DataFeature>(
      id,
      columnValues: columnValues(DataFeature.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DataFeature]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<DataFeature>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<DataFeatureUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<DataFeatureTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<DataFeatureTable>? orderBy,
    _i1.OrderByListBuilder<DataFeatureTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<DataFeature>(
      columnValues: columnValues(DataFeature.t.updateTable),
      where: where(DataFeature.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DataFeature.t),
      orderByList: orderByList?.call(DataFeature.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [DataFeature]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<DataFeature>> delete(
    _i1.Session session,
    List<DataFeature> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<DataFeature>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [DataFeature].
  Future<DataFeature> deleteRow(
    _i1.Session session,
    DataFeature row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DataFeature>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<DataFeature>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<DataFeatureTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<DataFeature>(
      where: where(DataFeature.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<DataFeatureTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<DataFeature>(
      where: where?.call(DataFeature.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
