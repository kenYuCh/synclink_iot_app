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
import '../models/group.dart' as _i3;
import 'package:synclinkiotapp_server/src/generated/protocol.dart' as _i4;

abstract class Invitation
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Invitation._({
    this.id,
    required this.token,
    required this.issuerId,
    this.issuer,
    required this.groupId,
    this.group,
    String? role,
    required this.expiresAt,
    bool? isUsed,
    int? codeStatus,
    String? codeDesc,
  }) : role = role ?? 'member',
       isUsed = isUsed ?? false,
       codeStatus = codeStatus ?? 999,
       codeDesc = codeDesc ?? '';

  factory Invitation({
    int? id,
    required String token,
    required _i1.UuidValue issuerId,
    _i2.AuthUser? issuer,
    required int groupId,
    _i3.Group? group,
    String? role,
    required DateTime expiresAt,
    bool? isUsed,
    int? codeStatus,
    String? codeDesc,
  }) = _InvitationImpl;

  factory Invitation.fromJson(Map<String, dynamic> jsonSerialization) {
    return Invitation(
      id: jsonSerialization['id'] as int?,
      token: jsonSerialization['token'] as String,
      issuerId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['issuerId'],
      ),
      issuer: jsonSerialization['issuer'] == null
          ? null
          : _i4.Protocol().deserialize<_i2.AuthUser>(
              jsonSerialization['issuer'],
            ),
      groupId: jsonSerialization['groupId'] as int,
      group: jsonSerialization['group'] == null
          ? null
          : _i4.Protocol().deserialize<_i3.Group>(jsonSerialization['group']),
      role: jsonSerialization['role'] as String?,
      expiresAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      isUsed: jsonSerialization['isUsed'] as bool?,
      codeStatus: jsonSerialization['codeStatus'] as int?,
      codeDesc: jsonSerialization['codeDesc'] as String?,
    );
  }

  static final t = InvitationTable();

  static const db = InvitationRepository._();

  @override
  int? id;

  String token;

  _i1.UuidValue issuerId;

  _i2.AuthUser? issuer;

  int groupId;

  _i3.Group? group;

  String role;

  DateTime expiresAt;

  bool isUsed;

  int? codeStatus;

  String? codeDesc;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Invitation]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Invitation copyWith({
    int? id,
    String? token,
    _i1.UuidValue? issuerId,
    _i2.AuthUser? issuer,
    int? groupId,
    _i3.Group? group,
    String? role,
    DateTime? expiresAt,
    bool? isUsed,
    int? codeStatus,
    String? codeDesc,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Invitation',
      if (id != null) 'id': id,
      'token': token,
      'issuerId': issuerId.toJson(),
      if (issuer != null) 'issuer': issuer?.toJson(),
      'groupId': groupId,
      if (group != null) 'group': group?.toJson(),
      'role': role,
      'expiresAt': expiresAt.toJson(),
      'isUsed': isUsed,
      if (codeStatus != null) 'codeStatus': codeStatus,
      if (codeDesc != null) 'codeDesc': codeDesc,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Invitation',
      if (id != null) 'id': id,
      'token': token,
      'issuerId': issuerId.toJson(),
      if (issuer != null) 'issuer': issuer?.toJsonForProtocol(),
      'groupId': groupId,
      if (group != null) 'group': group?.toJsonForProtocol(),
      'role': role,
      'expiresAt': expiresAt.toJson(),
      'isUsed': isUsed,
      if (codeStatus != null) 'codeStatus': codeStatus,
      if (codeDesc != null) 'codeDesc': codeDesc,
    };
  }

  static InvitationInclude include({
    _i2.AuthUserInclude? issuer,
    _i3.GroupInclude? group,
  }) {
    return InvitationInclude._(
      issuer: issuer,
      group: group,
    );
  }

  static InvitationIncludeList includeList({
    _i1.WhereExpressionBuilder<InvitationTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<InvitationTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<InvitationTable>? orderByList,
    InvitationInclude? include,
  }) {
    return InvitationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Invitation.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Invitation.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _InvitationImpl extends Invitation {
  _InvitationImpl({
    int? id,
    required String token,
    required _i1.UuidValue issuerId,
    _i2.AuthUser? issuer,
    required int groupId,
    _i3.Group? group,
    String? role,
    required DateTime expiresAt,
    bool? isUsed,
    int? codeStatus,
    String? codeDesc,
  }) : super._(
         id: id,
         token: token,
         issuerId: issuerId,
         issuer: issuer,
         groupId: groupId,
         group: group,
         role: role,
         expiresAt: expiresAt,
         isUsed: isUsed,
         codeStatus: codeStatus,
         codeDesc: codeDesc,
       );

  /// Returns a shallow copy of this [Invitation]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Invitation copyWith({
    Object? id = _Undefined,
    String? token,
    _i1.UuidValue? issuerId,
    Object? issuer = _Undefined,
    int? groupId,
    Object? group = _Undefined,
    String? role,
    DateTime? expiresAt,
    bool? isUsed,
    Object? codeStatus = _Undefined,
    Object? codeDesc = _Undefined,
  }) {
    return Invitation(
      id: id is int? ? id : this.id,
      token: token ?? this.token,
      issuerId: issuerId ?? this.issuerId,
      issuer: issuer is _i2.AuthUser? ? issuer : this.issuer?.copyWith(),
      groupId: groupId ?? this.groupId,
      group: group is _i3.Group? ? group : this.group?.copyWith(),
      role: role ?? this.role,
      expiresAt: expiresAt ?? this.expiresAt,
      isUsed: isUsed ?? this.isUsed,
      codeStatus: codeStatus is int? ? codeStatus : this.codeStatus,
      codeDesc: codeDesc is String? ? codeDesc : this.codeDesc,
    );
  }
}

class InvitationUpdateTable extends _i1.UpdateTable<InvitationTable> {
  InvitationUpdateTable(super.table);

  _i1.ColumnValue<String, String> token(String value) => _i1.ColumnValue(
    table.token,
    value,
  );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> issuerId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.issuerId,
        value,
      );

  _i1.ColumnValue<int, int> groupId(int value) => _i1.ColumnValue(
    table.groupId,
    value,
  );

  _i1.ColumnValue<String, String> role(String value) => _i1.ColumnValue(
    table.role,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> expiresAt(DateTime value) =>
      _i1.ColumnValue(
        table.expiresAt,
        value,
      );

  _i1.ColumnValue<bool, bool> isUsed(bool value) => _i1.ColumnValue(
    table.isUsed,
    value,
  );
}

class InvitationTable extends _i1.Table<int?> {
  InvitationTable({super.tableRelation}) : super(tableName: 'invitation') {
    updateTable = InvitationUpdateTable(this);
    token = _i1.ColumnString(
      'token',
      this,
    );
    issuerId = _i1.ColumnUuid(
      'issuerId',
      this,
    );
    groupId = _i1.ColumnInt(
      'groupId',
      this,
    );
    role = _i1.ColumnString(
      'role',
      this,
      hasDefault: true,
    );
    expiresAt = _i1.ColumnDateTime(
      'expiresAt',
      this,
    );
    isUsed = _i1.ColumnBool(
      'isUsed',
      this,
      hasDefault: true,
    );
  }

  late final InvitationUpdateTable updateTable;

  late final _i1.ColumnString token;

  late final _i1.ColumnUuid issuerId;

  _i2.AuthUserTable? _issuer;

  late final _i1.ColumnInt groupId;

  _i3.GroupTable? _group;

  late final _i1.ColumnString role;

  late final _i1.ColumnDateTime expiresAt;

  late final _i1.ColumnBool isUsed;

  _i2.AuthUserTable get issuer {
    if (_issuer != null) return _issuer!;
    _issuer = _i1.createRelationTable(
      relationFieldName: 'issuer',
      field: Invitation.t.issuerId,
      foreignField: _i2.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _issuer!;
  }

  _i3.GroupTable get group {
    if (_group != null) return _group!;
    _group = _i1.createRelationTable(
      relationFieldName: 'group',
      field: Invitation.t.groupId,
      foreignField: _i3.Group.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i3.GroupTable(tableRelation: foreignTableRelation),
    );
    return _group!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    token,
    issuerId,
    groupId,
    role,
    expiresAt,
    isUsed,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'issuer') {
      return issuer;
    }
    if (relationField == 'group') {
      return group;
    }
    return null;
  }
}

class InvitationInclude extends _i1.IncludeObject {
  InvitationInclude._({
    _i2.AuthUserInclude? issuer,
    _i3.GroupInclude? group,
  }) {
    _issuer = issuer;
    _group = group;
  }

  _i2.AuthUserInclude? _issuer;

  _i3.GroupInclude? _group;

  @override
  Map<String, _i1.Include?> get includes => {
    'issuer': _issuer,
    'group': _group,
  };

  @override
  _i1.Table<int?> get table => Invitation.t;
}

class InvitationIncludeList extends _i1.IncludeList {
  InvitationIncludeList._({
    _i1.WhereExpressionBuilder<InvitationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Invitation.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Invitation.t;
}

class InvitationRepository {
  const InvitationRepository._();

  final attachRow = const InvitationAttachRowRepository._();

  /// Returns a list of [Invitation]s matching the given query parameters.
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
  Future<List<Invitation>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<InvitationTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<InvitationTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<InvitationTable>? orderByList,
    _i1.Transaction? transaction,
    InvitationInclude? include,
  }) async {
    return session.db.find<Invitation>(
      where: where?.call(Invitation.t),
      orderBy: orderBy?.call(Invitation.t),
      orderByList: orderByList?.call(Invitation.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [Invitation] matching the given query parameters.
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
  Future<Invitation?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<InvitationTable>? where,
    int? offset,
    _i1.OrderByBuilder<InvitationTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<InvitationTable>? orderByList,
    _i1.Transaction? transaction,
    InvitationInclude? include,
  }) async {
    return session.db.findFirstRow<Invitation>(
      where: where?.call(Invitation.t),
      orderBy: orderBy?.call(Invitation.t),
      orderByList: orderByList?.call(Invitation.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [Invitation] by its [id] or null if no such row exists.
  Future<Invitation?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    InvitationInclude? include,
  }) async {
    return session.db.findById<Invitation>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [Invitation]s in the list and returns the inserted rows.
  ///
  /// The returned [Invitation]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<Invitation>> insert(
    _i1.Session session,
    List<Invitation> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Invitation>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [Invitation] and returns the inserted row.
  ///
  /// The returned [Invitation] will have its `id` field set.
  Future<Invitation> insertRow(
    _i1.Session session,
    Invitation row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Invitation>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Invitation]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Invitation>> update(
    _i1.Session session,
    List<Invitation> rows, {
    _i1.ColumnSelections<InvitationTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Invitation>(
      rows,
      columns: columns?.call(Invitation.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Invitation]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Invitation> updateRow(
    _i1.Session session,
    Invitation row, {
    _i1.ColumnSelections<InvitationTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Invitation>(
      row,
      columns: columns?.call(Invitation.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Invitation] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Invitation?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<InvitationUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Invitation>(
      id,
      columnValues: columnValues(Invitation.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Invitation]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Invitation>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<InvitationUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<InvitationTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<InvitationTable>? orderBy,
    _i1.OrderByListBuilder<InvitationTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Invitation>(
      columnValues: columnValues(Invitation.t.updateTable),
      where: where(Invitation.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Invitation.t),
      orderByList: orderByList?.call(Invitation.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Invitation]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Invitation>> delete(
    _i1.Session session,
    List<Invitation> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Invitation>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Invitation].
  Future<Invitation> deleteRow(
    _i1.Session session,
    Invitation row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Invitation>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Invitation>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<InvitationTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Invitation>(
      where: where(Invitation.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<InvitationTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Invitation>(
      where: where?.call(Invitation.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class InvitationAttachRowRepository {
  const InvitationAttachRowRepository._();

  /// Creates a relation between the given [Invitation] and [AuthUser]
  /// by setting the [Invitation]'s foreign key `issuerId` to refer to the [AuthUser].
  Future<void> issuer(
    _i1.Session session,
    Invitation invitation,
    _i2.AuthUser issuer, {
    _i1.Transaction? transaction,
  }) async {
    if (invitation.id == null) {
      throw ArgumentError.notNull('invitation.id');
    }
    if (issuer.id == null) {
      throw ArgumentError.notNull('issuer.id');
    }

    var $invitation = invitation.copyWith(issuerId: issuer.id);
    await session.db.updateRow<Invitation>(
      $invitation,
      columns: [Invitation.t.issuerId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [Invitation] and [Group]
  /// by setting the [Invitation]'s foreign key `groupId` to refer to the [Group].
  Future<void> group(
    _i1.Session session,
    Invitation invitation,
    _i3.Group group, {
    _i1.Transaction? transaction,
  }) async {
    if (invitation.id == null) {
      throw ArgumentError.notNull('invitation.id');
    }
    if (group.id == null) {
      throw ArgumentError.notNull('group.id');
    }

    var $invitation = invitation.copyWith(groupId: group.id);
    await session.db.updateRow<Invitation>(
      $invitation,
      columns: [Invitation.t.groupId],
      transaction: transaction,
    );
  }
}
