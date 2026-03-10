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

abstract class BModel implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  BModel._({
    this.id,
    required this.name,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory BModel({
    int? id,
    required String name,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _BModelImpl;

  factory BModel.fromJson(Map<String, dynamic> jsonSerialization) {
    return BModel(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = BModelTable();

  static const db = BModelRepository._();

  @override
  int? id;

  String name;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [BModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  BModel copyWith({
    int? id,
    String? name,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BModel',
      if (id != null) 'id': id,
      'name': name,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BModel',
      if (id != null) 'id': id,
      'name': name,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static BModelInclude include() {
    return BModelInclude._();
  }

  static BModelIncludeList includeList({
    _i1.WhereExpressionBuilder<BModelTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<BModelTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<BModelTable>? orderByList,
    BModelInclude? include,
  }) {
    return BModelIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BModel.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(BModel.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BModelImpl extends BModel {
  _BModelImpl({
    int? id,
    required String name,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         name: name,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [BModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  BModel copyWith({
    Object? id = _Undefined,
    String? name,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return BModel(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class BModelUpdateTable extends _i1.UpdateTable<BModelTable> {
  BModelUpdateTable(super.table);

  _i1.ColumnValue<String, String> name(String value) => _i1.ColumnValue(
    table.name,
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

class BModelTable extends _i1.Table<int?> {
  BModelTable({super.tableRelation}) : super(tableName: 'b_model') {
    updateTable = BModelUpdateTable(this);
    name = _i1.ColumnString(
      'name',
      this,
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

  late final BModelUpdateTable updateTable;

  late final _i1.ColumnString name;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    name,
    createdAt,
    updatedAt,
  ];
}

class BModelInclude extends _i1.IncludeObject {
  BModelInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => BModel.t;
}

class BModelIncludeList extends _i1.IncludeList {
  BModelIncludeList._({
    _i1.WhereExpressionBuilder<BModelTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(BModel.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => BModel.t;
}

class BModelRepository {
  const BModelRepository._();

  /// Returns a list of [BModel]s matching the given query parameters.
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
  Future<List<BModel>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<BModelTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<BModelTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<BModelTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<BModel>(
      where: where?.call(BModel.t),
      orderBy: orderBy?.call(BModel.t),
      orderByList: orderByList?.call(BModel.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [BModel] matching the given query parameters.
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
  Future<BModel?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<BModelTable>? where,
    int? offset,
    _i1.OrderByBuilder<BModelTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<BModelTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<BModel>(
      where: where?.call(BModel.t),
      orderBy: orderBy?.call(BModel.t),
      orderByList: orderByList?.call(BModel.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [BModel] by its [id] or null if no such row exists.
  Future<BModel?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<BModel>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [BModel]s in the list and returns the inserted rows.
  ///
  /// The returned [BModel]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<BModel>> insert(
    _i1.Session session,
    List<BModel> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<BModel>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [BModel] and returns the inserted row.
  ///
  /// The returned [BModel] will have its `id` field set.
  Future<BModel> insertRow(
    _i1.Session session,
    BModel row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<BModel>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [BModel]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<BModel>> update(
    _i1.Session session,
    List<BModel> rows, {
    _i1.ColumnSelections<BModelTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<BModel>(
      rows,
      columns: columns?.call(BModel.t),
      transaction: transaction,
    );
  }

  /// Updates a single [BModel]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<BModel> updateRow(
    _i1.Session session,
    BModel row, {
    _i1.ColumnSelections<BModelTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<BModel>(
      row,
      columns: columns?.call(BModel.t),
      transaction: transaction,
    );
  }

  /// Updates a single [BModel] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<BModel?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<BModelUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<BModel>(
      id,
      columnValues: columnValues(BModel.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [BModel]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<BModel>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<BModelUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<BModelTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<BModelTable>? orderBy,
    _i1.OrderByListBuilder<BModelTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<BModel>(
      columnValues: columnValues(BModel.t.updateTable),
      where: where(BModel.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BModel.t),
      orderByList: orderByList?.call(BModel.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [BModel]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<BModel>> delete(
    _i1.Session session,
    List<BModel> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<BModel>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [BModel].
  Future<BModel> deleteRow(
    _i1.Session session,
    BModel row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<BModel>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<BModel>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<BModelTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<BModel>(
      where: where(BModel.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<BModelTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<BModel>(
      where: where?.call(BModel.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
