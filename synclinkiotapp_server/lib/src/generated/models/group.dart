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
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _i2;
import '../models/area.dart' as _i3;
import 'package:synclinkiotapp_server/src/generated/protocol.dart' as _i4;

abstract class Group implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Group._({
    this.id,
    required this.name,
    this.description,
    required this.authUserId,
    this.authUser,
    this.areas,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? codeStatus,
    String? codeDesc,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now(),
       codeStatus = codeStatus ?? 999,
       codeDesc = codeDesc ?? '';

  factory Group({
    int? id,
    required String name,
    String? description,
    required _i1.UuidValue authUserId,
    _i2.AuthUser? authUser,
    List<_i3.Area>? areas,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? codeStatus,
    String? codeDesc,
  }) = _GroupImpl;

  factory Group.fromJson(Map<String, dynamic> jsonSerialization) {
    return Group(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String?,
      authUserId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i4.Protocol().deserialize<_i2.AuthUser>(
              jsonSerialization['authUser'],
            ),
      areas: jsonSerialization['areas'] == null
          ? null
          : _i4.Protocol().deserialize<List<_i3.Area>>(
              jsonSerialization['areas'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
      codeStatus: jsonSerialization['codeStatus'] as int?,
      codeDesc: jsonSerialization['codeDesc'] as String?,
    );
  }

  static final t = GroupTable();

  static const db = GroupRepository._();

  @override
  int? id;

  String name;

  String? description;

  _i1.UuidValue authUserId;

  _i2.AuthUser? authUser;

  List<_i3.Area>? areas;

  DateTime createdAt;

  DateTime updatedAt;

  int? codeStatus;

  String? codeDesc;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Group]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Group copyWith({
    int? id,
    String? name,
    String? description,
    _i1.UuidValue? authUserId,
    _i2.AuthUser? authUser,
    List<_i3.Area>? areas,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? codeStatus,
    String? codeDesc,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Group',
      if (id != null) 'id': id,
      'name': name,
      if (description != null) 'description': description,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      if (areas != null) 'areas': areas?.toJson(valueToJson: (v) => v.toJson()),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (codeStatus != null) 'codeStatus': codeStatus,
      if (codeDesc != null) 'codeDesc': codeDesc,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Group',
      if (id != null) 'id': id,
      'name': name,
      if (description != null) 'description': description,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJsonForProtocol(),
      if (areas != null)
        'areas': areas?.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (codeStatus != null) 'codeStatus': codeStatus,
      if (codeDesc != null) 'codeDesc': codeDesc,
    };
  }

  static GroupInclude include({
    _i2.AuthUserInclude? authUser,
    _i3.AreaIncludeList? areas,
  }) {
    return GroupInclude._(
      authUser: authUser,
      areas: areas,
    );
  }

  static GroupIncludeList includeList({
    _i1.WhereExpressionBuilder<GroupTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<GroupTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<GroupTable>? orderByList,
    GroupInclude? include,
  }) {
    return GroupIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Group.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Group.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GroupImpl extends Group {
  _GroupImpl({
    int? id,
    required String name,
    String? description,
    required _i1.UuidValue authUserId,
    _i2.AuthUser? authUser,
    List<_i3.Area>? areas,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? codeStatus,
    String? codeDesc,
  }) : super._(
         id: id,
         name: name,
         description: description,
         authUserId: authUserId,
         authUser: authUser,
         areas: areas,
         createdAt: createdAt,
         updatedAt: updatedAt,
         codeStatus: codeStatus,
         codeDesc: codeDesc,
       );

  /// Returns a shallow copy of this [Group]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Group copyWith({
    Object? id = _Undefined,
    String? name,
    Object? description = _Undefined,
    _i1.UuidValue? authUserId,
    Object? authUser = _Undefined,
    Object? areas = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
    Object? codeStatus = _Undefined,
    Object? codeDesc = _Undefined,
  }) {
    return Group(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      description: description is String? ? description : this.description,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _i2.AuthUser?
          ? authUser
          : this.authUser?.copyWith(),
      areas: areas is List<_i3.Area>?
          ? areas
          : this.areas?.map((e0) => e0.copyWith()).toList(),
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      codeStatus: codeStatus is int? ? codeStatus : this.codeStatus,
      codeDesc: codeDesc is String? ? codeDesc : this.codeDesc,
    );
  }
}

class GroupUpdateTable extends _i1.UpdateTable<GroupTable> {
  GroupUpdateTable(super.table);

  _i1.ColumnValue<String, String> name(String value) => _i1.ColumnValue(
    table.name,
    value,
  );

  _i1.ColumnValue<String, String> description(String? value) => _i1.ColumnValue(
    table.description,
    value,
  );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> authUserId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.authUserId,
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

class GroupTable extends _i1.Table<int?> {
  GroupTable({super.tableRelation}) : super(tableName: 'group') {
    updateTable = GroupUpdateTable(this);
    name = _i1.ColumnString(
      'name',
      this,
    );
    description = _i1.ColumnString(
      'description',
      this,
    );
    authUserId = _i1.ColumnUuid(
      'authUserId',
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

  late final GroupUpdateTable updateTable;

  late final _i1.ColumnString name;

  late final _i1.ColumnString description;

  late final _i1.ColumnUuid authUserId;

  _i2.AuthUserTable? _authUser;

  _i3.AreaTable? ___areas;

  _i1.ManyRelation<_i3.AreaTable>? _areas;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  _i2.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _i1.createRelationTable(
      relationFieldName: 'authUser',
      field: Group.t.authUserId,
      foreignField: _i2.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _authUser!;
  }

  _i3.AreaTable get __areas {
    if (___areas != null) return ___areas!;
    ___areas = _i1.createRelationTable(
      relationFieldName: '__areas',
      field: Group.t.id,
      foreignField: _i3.Area.t.groupId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i3.AreaTable(tableRelation: foreignTableRelation),
    );
    return ___areas!;
  }

  _i1.ManyRelation<_i3.AreaTable> get areas {
    if (_areas != null) return _areas!;
    var relationTable = _i1.createRelationTable(
      relationFieldName: 'areas',
      field: Group.t.id,
      foreignField: _i3.Area.t.groupId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i3.AreaTable(tableRelation: foreignTableRelation),
    );
    _areas = _i1.ManyRelation<_i3.AreaTable>(
      tableWithRelations: relationTable,
      table: _i3.AreaTable(
        tableRelation: relationTable.tableRelation!.lastRelation,
      ),
    );
    return _areas!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    name,
    description,
    authUserId,
    createdAt,
    updatedAt,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'authUser') {
      return authUser;
    }
    if (relationField == 'areas') {
      return __areas;
    }
    return null;
  }
}

class GroupInclude extends _i1.IncludeObject {
  GroupInclude._({
    _i2.AuthUserInclude? authUser,
    _i3.AreaIncludeList? areas,
  }) {
    _authUser = authUser;
    _areas = areas;
  }

  _i2.AuthUserInclude? _authUser;

  _i3.AreaIncludeList? _areas;

  @override
  Map<String, _i1.Include?> get includes => {
    'authUser': _authUser,
    'areas': _areas,
  };

  @override
  _i1.Table<int?> get table => Group.t;
}

class GroupIncludeList extends _i1.IncludeList {
  GroupIncludeList._({
    _i1.WhereExpressionBuilder<GroupTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Group.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Group.t;
}

class GroupRepository {
  const GroupRepository._();

  final attach = const GroupAttachRepository._();

  final attachRow = const GroupAttachRowRepository._();

  /// Returns a list of [Group]s matching the given query parameters.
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
  Future<List<Group>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<GroupTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<GroupTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<GroupTable>? orderByList,
    _i1.Transaction? transaction,
    GroupInclude? include,
  }) async {
    return session.db.find<Group>(
      where: where?.call(Group.t),
      orderBy: orderBy?.call(Group.t),
      orderByList: orderByList?.call(Group.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [Group] matching the given query parameters.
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
  Future<Group?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<GroupTable>? where,
    int? offset,
    _i1.OrderByBuilder<GroupTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<GroupTable>? orderByList,
    _i1.Transaction? transaction,
    GroupInclude? include,
  }) async {
    return session.db.findFirstRow<Group>(
      where: where?.call(Group.t),
      orderBy: orderBy?.call(Group.t),
      orderByList: orderByList?.call(Group.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [Group] by its [id] or null if no such row exists.
  Future<Group?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    GroupInclude? include,
  }) async {
    return session.db.findById<Group>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [Group]s in the list and returns the inserted rows.
  ///
  /// The returned [Group]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<Group>> insert(
    _i1.Session session,
    List<Group> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Group>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [Group] and returns the inserted row.
  ///
  /// The returned [Group] will have its `id` field set.
  Future<Group> insertRow(
    _i1.Session session,
    Group row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Group>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Group]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Group>> update(
    _i1.Session session,
    List<Group> rows, {
    _i1.ColumnSelections<GroupTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Group>(
      rows,
      columns: columns?.call(Group.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Group]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Group> updateRow(
    _i1.Session session,
    Group row, {
    _i1.ColumnSelections<GroupTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Group>(
      row,
      columns: columns?.call(Group.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Group] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Group?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<GroupUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Group>(
      id,
      columnValues: columnValues(Group.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Group]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Group>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<GroupUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<GroupTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<GroupTable>? orderBy,
    _i1.OrderByListBuilder<GroupTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Group>(
      columnValues: columnValues(Group.t.updateTable),
      where: where(Group.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Group.t),
      orderByList: orderByList?.call(Group.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Group]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Group>> delete(
    _i1.Session session,
    List<Group> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Group>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Group].
  Future<Group> deleteRow(
    _i1.Session session,
    Group row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Group>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Group>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<GroupTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Group>(
      where: where(Group.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<GroupTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Group>(
      where: where?.call(Group.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class GroupAttachRepository {
  const GroupAttachRepository._();

  /// Creates a relation between this [Group] and the given [Area]s
  /// by setting each [Area]'s foreign key `groupId` to refer to this [Group].
  Future<void> areas(
    _i1.Session session,
    Group group,
    List<_i3.Area> area, {
    _i1.Transaction? transaction,
  }) async {
    if (area.any((e) => e.id == null)) {
      throw ArgumentError.notNull('area.id');
    }
    if (group.id == null) {
      throw ArgumentError.notNull('group.id');
    }

    var $area = area.map((e) => e.copyWith(groupId: group.id)).toList();
    await session.db.update<_i3.Area>(
      $area,
      columns: [_i3.Area.t.groupId],
      transaction: transaction,
    );
  }
}

class GroupAttachRowRepository {
  const GroupAttachRowRepository._();

  /// Creates a relation between the given [Group] and [AuthUser]
  /// by setting the [Group]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _i1.Session session,
    Group group,
    _i2.AuthUser authUser, {
    _i1.Transaction? transaction,
  }) async {
    if (group.id == null) {
      throw ArgumentError.notNull('group.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $group = group.copyWith(authUserId: authUser.id);
    await session.db.updateRow<Group>(
      $group,
      columns: [Group.t.authUserId],
      transaction: transaction,
    );
  }

  /// Creates a relation between this [Group] and the given [Area]
  /// by setting the [Area]'s foreign key `groupId` to refer to this [Group].
  Future<void> areas(
    _i1.Session session,
    Group group,
    _i3.Area area, {
    _i1.Transaction? transaction,
  }) async {
    if (area.id == null) {
      throw ArgumentError.notNull('area.id');
    }
    if (group.id == null) {
      throw ArgumentError.notNull('group.id');
    }

    var $area = area.copyWith(groupId: group.id);
    await session.db.updateRow<_i3.Area>(
      $area,
      columns: [_i3.Area.t.groupId],
      transaction: transaction,
    );
  }
}
