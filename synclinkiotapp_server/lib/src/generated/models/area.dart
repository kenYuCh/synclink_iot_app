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
import '../models/group.dart' as _i2;
import 'package:synclinkiotapp_server/src/generated/protocol.dart' as _i3;

abstract class Area implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Area._({
    this.id,
    required this.name,
    required this.groupId,
    this.group,
    this.parentId,
    DateTime? createdAt,
    int? codeStatus,
    String? codeDesc,
  }) : createdAt = createdAt ?? DateTime.now(),
       codeStatus = codeStatus ?? 999,
       codeDesc = codeDesc ?? '';

  factory Area({
    int? id,
    required String name,
    required int groupId,
    _i2.Group? group,
    int? parentId,
    DateTime? createdAt,
    int? codeStatus,
    String? codeDesc,
  }) = _AreaImpl;

  factory Area.fromJson(Map<String, dynamic> jsonSerialization) {
    return Area(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      groupId: jsonSerialization['groupId'] as int,
      group: jsonSerialization['group'] == null
          ? null
          : _i3.Protocol().deserialize<_i2.Group>(jsonSerialization['group']),
      parentId: jsonSerialization['parentId'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      codeStatus: jsonSerialization['codeStatus'] as int?,
      codeDesc: jsonSerialization['codeDesc'] as String?,
    );
  }

  static final t = AreaTable();

  static const db = AreaRepository._();

  @override
  int? id;

  String name;

  int groupId;

  _i2.Group? group;

  int? parentId;

  DateTime createdAt;

  int? codeStatus;

  String? codeDesc;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Area]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Area copyWith({
    int? id,
    String? name,
    int? groupId,
    _i2.Group? group,
    int? parentId,
    DateTime? createdAt,
    int? codeStatus,
    String? codeDesc,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Area',
      if (id != null) 'id': id,
      'name': name,
      'groupId': groupId,
      if (group != null) 'group': group?.toJson(),
      if (parentId != null) 'parentId': parentId,
      'createdAt': createdAt.toJson(),
      if (codeStatus != null) 'codeStatus': codeStatus,
      if (codeDesc != null) 'codeDesc': codeDesc,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Area',
      if (id != null) 'id': id,
      'name': name,
      'groupId': groupId,
      if (group != null) 'group': group?.toJsonForProtocol(),
      if (parentId != null) 'parentId': parentId,
      'createdAt': createdAt.toJson(),
      if (codeStatus != null) 'codeStatus': codeStatus,
      if (codeDesc != null) 'codeDesc': codeDesc,
    };
  }

  static AreaInclude include({_i2.GroupInclude? group}) {
    return AreaInclude._(group: group);
  }

  static AreaIncludeList includeList({
    _i1.WhereExpressionBuilder<AreaTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AreaTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AreaTable>? orderByList,
    AreaInclude? include,
  }) {
    return AreaIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Area.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Area.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AreaImpl extends Area {
  _AreaImpl({
    int? id,
    required String name,
    required int groupId,
    _i2.Group? group,
    int? parentId,
    DateTime? createdAt,
    int? codeStatus,
    String? codeDesc,
  }) : super._(
         id: id,
         name: name,
         groupId: groupId,
         group: group,
         parentId: parentId,
         createdAt: createdAt,
         codeStatus: codeStatus,
         codeDesc: codeDesc,
       );

  /// Returns a shallow copy of this [Area]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Area copyWith({
    Object? id = _Undefined,
    String? name,
    int? groupId,
    Object? group = _Undefined,
    Object? parentId = _Undefined,
    DateTime? createdAt,
    Object? codeStatus = _Undefined,
    Object? codeDesc = _Undefined,
  }) {
    return Area(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      groupId: groupId ?? this.groupId,
      group: group is _i2.Group? ? group : this.group?.copyWith(),
      parentId: parentId is int? ? parentId : this.parentId,
      createdAt: createdAt ?? this.createdAt,
      codeStatus: codeStatus is int? ? codeStatus : this.codeStatus,
      codeDesc: codeDesc is String? ? codeDesc : this.codeDesc,
    );
  }
}

class AreaUpdateTable extends _i1.UpdateTable<AreaTable> {
  AreaUpdateTable(super.table);

  _i1.ColumnValue<String, String> name(String value) => _i1.ColumnValue(
    table.name,
    value,
  );

  _i1.ColumnValue<int, int> groupId(int value) => _i1.ColumnValue(
    table.groupId,
    value,
  );

  _i1.ColumnValue<int, int> parentId(int? value) => _i1.ColumnValue(
    table.parentId,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );
}

class AreaTable extends _i1.Table<int?> {
  AreaTable({super.tableRelation}) : super(tableName: 'area') {
    updateTable = AreaUpdateTable(this);
    name = _i1.ColumnString(
      'name',
      this,
    );
    groupId = _i1.ColumnInt(
      'groupId',
      this,
    );
    parentId = _i1.ColumnInt(
      'parentId',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final AreaUpdateTable updateTable;

  late final _i1.ColumnString name;

  late final _i1.ColumnInt groupId;

  _i2.GroupTable? _group;

  late final _i1.ColumnInt parentId;

  late final _i1.ColumnDateTime createdAt;

  _i2.GroupTable get group {
    if (_group != null) return _group!;
    _group = _i1.createRelationTable(
      relationFieldName: 'group',
      field: Area.t.groupId,
      foreignField: _i2.Group.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.GroupTable(tableRelation: foreignTableRelation),
    );
    return _group!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    name,
    groupId,
    parentId,
    createdAt,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'group') {
      return group;
    }
    return null;
  }
}

class AreaInclude extends _i1.IncludeObject {
  AreaInclude._({_i2.GroupInclude? group}) {
    _group = group;
  }

  _i2.GroupInclude? _group;

  @override
  Map<String, _i1.Include?> get includes => {'group': _group};

  @override
  _i1.Table<int?> get table => Area.t;
}

class AreaIncludeList extends _i1.IncludeList {
  AreaIncludeList._({
    _i1.WhereExpressionBuilder<AreaTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Area.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Area.t;
}

class AreaRepository {
  const AreaRepository._();

  final attachRow = const AreaAttachRowRepository._();

  /// Returns a list of [Area]s matching the given query parameters.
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
  Future<List<Area>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<AreaTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AreaTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AreaTable>? orderByList,
    _i1.Transaction? transaction,
    AreaInclude? include,
  }) async {
    return session.db.find<Area>(
      where: where?.call(Area.t),
      orderBy: orderBy?.call(Area.t),
      orderByList: orderByList?.call(Area.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [Area] matching the given query parameters.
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
  Future<Area?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<AreaTable>? where,
    int? offset,
    _i1.OrderByBuilder<AreaTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AreaTable>? orderByList,
    _i1.Transaction? transaction,
    AreaInclude? include,
  }) async {
    return session.db.findFirstRow<Area>(
      where: where?.call(Area.t),
      orderBy: orderBy?.call(Area.t),
      orderByList: orderByList?.call(Area.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [Area] by its [id] or null if no such row exists.
  Future<Area?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    AreaInclude? include,
  }) async {
    return session.db.findById<Area>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [Area]s in the list and returns the inserted rows.
  ///
  /// The returned [Area]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<Area>> insert(
    _i1.Session session,
    List<Area> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Area>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [Area] and returns the inserted row.
  ///
  /// The returned [Area] will have its `id` field set.
  Future<Area> insertRow(
    _i1.Session session,
    Area row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Area>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Area]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Area>> update(
    _i1.Session session,
    List<Area> rows, {
    _i1.ColumnSelections<AreaTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Area>(
      rows,
      columns: columns?.call(Area.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Area]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Area> updateRow(
    _i1.Session session,
    Area row, {
    _i1.ColumnSelections<AreaTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Area>(
      row,
      columns: columns?.call(Area.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Area] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Area?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<AreaUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Area>(
      id,
      columnValues: columnValues(Area.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Area]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Area>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<AreaUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<AreaTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AreaTable>? orderBy,
    _i1.OrderByListBuilder<AreaTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Area>(
      columnValues: columnValues(Area.t.updateTable),
      where: where(Area.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Area.t),
      orderByList: orderByList?.call(Area.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Area]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Area>> delete(
    _i1.Session session,
    List<Area> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Area>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Area].
  Future<Area> deleteRow(
    _i1.Session session,
    Area row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Area>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Area>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<AreaTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Area>(
      where: where(Area.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<AreaTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Area>(
      where: where?.call(Area.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class AreaAttachRowRepository {
  const AreaAttachRowRepository._();

  /// Creates a relation between the given [Area] and [Group]
  /// by setting the [Area]'s foreign key `groupId` to refer to the [Group].
  Future<void> group(
    _i1.Session session,
    Area area,
    _i2.Group group, {
    _i1.Transaction? transaction,
  }) async {
    if (area.id == null) {
      throw ArgumentError.notNull('area.id');
    }
    if (group.id == null) {
      throw ArgumentError.notNull('group.id');
    }

    var $area = area.copyWith(groupId: group.id);
    await session.db.updateRow<Area>(
      $area,
      columns: [Area.t.groupId],
      transaction: transaction,
    );
  }
}
