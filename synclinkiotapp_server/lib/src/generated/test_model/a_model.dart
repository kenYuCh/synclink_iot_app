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
import '../test_model/b_model.dart' as _i2;
import 'package:synclinkiotapp_server/src/generated/protocol.dart' as _i3;

abstract class AModel implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  AModel._({
    this.id,
    required this.name,
    required this.bModelId,
    this.bModel,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory AModel({
    int? id,
    required String name,
    required int bModelId,
    _i2.BModel? bModel,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _AModelImpl;

  factory AModel.fromJson(Map<String, dynamic> jsonSerialization) {
    return AModel(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      bModelId: jsonSerialization['bModelId'] as int,
      bModel: jsonSerialization['bModel'] == null
          ? null
          : _i3.Protocol().deserialize<_i2.BModel>(jsonSerialization['bModel']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = AModelTable();

  static const db = AModelRepository._();

  @override
  int? id;

  String name;

  int bModelId;

  _i2.BModel? bModel;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [AModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AModel copyWith({
    int? id,
    String? name,
    int? bModelId,
    _i2.BModel? bModel,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AModel',
      if (id != null) 'id': id,
      'name': name,
      'bModelId': bModelId,
      if (bModel != null) 'bModel': bModel?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AModel',
      if (id != null) 'id': id,
      'name': name,
      'bModelId': bModelId,
      if (bModel != null) 'bModel': bModel?.toJsonForProtocol(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static AModelInclude include({_i2.BModelInclude? bModel}) {
    return AModelInclude._(bModel: bModel);
  }

  static AModelIncludeList includeList({
    _i1.WhereExpressionBuilder<AModelTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AModelTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AModelTable>? orderByList,
    AModelInclude? include,
  }) {
    return AModelIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AModel.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(AModel.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AModelImpl extends AModel {
  _AModelImpl({
    int? id,
    required String name,
    required int bModelId,
    _i2.BModel? bModel,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         name: name,
         bModelId: bModelId,
         bModel: bModel,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [AModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  AModel copyWith({
    Object? id = _Undefined,
    String? name,
    int? bModelId,
    Object? bModel = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AModel(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      bModelId: bModelId ?? this.bModelId,
      bModel: bModel is _i2.BModel? ? bModel : this.bModel?.copyWith(),
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class AModelUpdateTable extends _i1.UpdateTable<AModelTable> {
  AModelUpdateTable(super.table);

  _i1.ColumnValue<String, String> name(String value) => _i1.ColumnValue(
    table.name,
    value,
  );

  _i1.ColumnValue<int, int> bModelId(int value) => _i1.ColumnValue(
    table.bModelId,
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

class AModelTable extends _i1.Table<int?> {
  AModelTable({super.tableRelation}) : super(tableName: 'a_model') {
    updateTable = AModelUpdateTable(this);
    name = _i1.ColumnString(
      'name',
      this,
    );
    bModelId = _i1.ColumnInt(
      'bModelId',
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

  late final AModelUpdateTable updateTable;

  late final _i1.ColumnString name;

  late final _i1.ColumnInt bModelId;

  _i2.BModelTable? _bModel;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  _i2.BModelTable get bModel {
    if (_bModel != null) return _bModel!;
    _bModel = _i1.createRelationTable(
      relationFieldName: 'bModel',
      field: AModel.t.bModelId,
      foreignField: _i2.BModel.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.BModelTable(tableRelation: foreignTableRelation),
    );
    return _bModel!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    name,
    bModelId,
    createdAt,
    updatedAt,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'bModel') {
      return bModel;
    }
    return null;
  }
}

class AModelInclude extends _i1.IncludeObject {
  AModelInclude._({_i2.BModelInclude? bModel}) {
    _bModel = bModel;
  }

  _i2.BModelInclude? _bModel;

  @override
  Map<String, _i1.Include?> get includes => {'bModel': _bModel};

  @override
  _i1.Table<int?> get table => AModel.t;
}

class AModelIncludeList extends _i1.IncludeList {
  AModelIncludeList._({
    _i1.WhereExpressionBuilder<AModelTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AModel.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => AModel.t;
}

class AModelRepository {
  const AModelRepository._();

  final attachRow = const AModelAttachRowRepository._();

  /// Returns a list of [AModel]s matching the given query parameters.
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
  Future<List<AModel>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<AModelTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AModelTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AModelTable>? orderByList,
    _i1.Transaction? transaction,
    AModelInclude? include,
  }) async {
    return session.db.find<AModel>(
      where: where?.call(AModel.t),
      orderBy: orderBy?.call(AModel.t),
      orderByList: orderByList?.call(AModel.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [AModel] matching the given query parameters.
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
  Future<AModel?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<AModelTable>? where,
    int? offset,
    _i1.OrderByBuilder<AModelTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AModelTable>? orderByList,
    _i1.Transaction? transaction,
    AModelInclude? include,
  }) async {
    return session.db.findFirstRow<AModel>(
      where: where?.call(AModel.t),
      orderBy: orderBy?.call(AModel.t),
      orderByList: orderByList?.call(AModel.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [AModel] by its [id] or null if no such row exists.
  Future<AModel?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    AModelInclude? include,
  }) async {
    return session.db.findById<AModel>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [AModel]s in the list and returns the inserted rows.
  ///
  /// The returned [AModel]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<AModel>> insert(
    _i1.Session session,
    List<AModel> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<AModel>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [AModel] and returns the inserted row.
  ///
  /// The returned [AModel] will have its `id` field set.
  Future<AModel> insertRow(
    _i1.Session session,
    AModel row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<AModel>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [AModel]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<AModel>> update(
    _i1.Session session,
    List<AModel> rows, {
    _i1.ColumnSelections<AModelTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<AModel>(
      rows,
      columns: columns?.call(AModel.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AModel]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AModel> updateRow(
    _i1.Session session,
    AModel row, {
    _i1.ColumnSelections<AModelTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<AModel>(
      row,
      columns: columns?.call(AModel.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AModel] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AModel?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<AModelUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<AModel>(
      id,
      columnValues: columnValues(AModel.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AModel]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<AModel>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<AModelUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<AModelTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AModelTable>? orderBy,
    _i1.OrderByListBuilder<AModelTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<AModel>(
      columnValues: columnValues(AModel.t.updateTable),
      where: where(AModel.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AModel.t),
      orderByList: orderByList?.call(AModel.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [AModel]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<AModel>> delete(
    _i1.Session session,
    List<AModel> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<AModel>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [AModel].
  Future<AModel> deleteRow(
    _i1.Session session,
    AModel row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AModel>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<AModel>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<AModelTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<AModel>(
      where: where(AModel.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<AModelTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<AModel>(
      where: where?.call(AModel.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class AModelAttachRowRepository {
  const AModelAttachRowRepository._();

  /// Creates a relation between the given [AModel] and [BModel]
  /// by setting the [AModel]'s foreign key `bModelId` to refer to the [BModel].
  Future<void> bModel(
    _i1.Session session,
    AModel aModel,
    _i2.BModel bModel, {
    _i1.Transaction? transaction,
  }) async {
    if (aModel.id == null) {
      throw ArgumentError.notNull('aModel.id');
    }
    if (bModel.id == null) {
      throw ArgumentError.notNull('bModel.id');
    }

    var $aModel = aModel.copyWith(bModelId: bModel.id);
    await session.db.updateRow<AModel>(
      $aModel,
      columns: [AModel.t.bModelId],
      transaction: transaction,
    );
  }
}
