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
import 'package:synclinkiotapp_server/src/generated/protocol.dart' as _i3;

abstract class StreamRoom
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  StreamRoom._({
    this.id,
    this.name,
    required this.secretKey,
    required this.creatorId,
    this.creator,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory StreamRoom({
    int? id,
    String? name,
    required String secretKey,
    required _i1.UuidValue creatorId,
    _i2.AuthUser? creator,
    DateTime? createdAt,
  }) = _StreamRoomImpl;

  factory StreamRoom.fromJson(Map<String, dynamic> jsonSerialization) {
    return StreamRoom(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String?,
      secretKey: jsonSerialization['secretKey'] as String,
      creatorId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['creatorId'],
      ),
      creator: jsonSerialization['creator'] == null
          ? null
          : _i3.Protocol().deserialize<_i2.AuthUser>(
              jsonSerialization['creator'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = StreamRoomTable();

  static const db = StreamRoomRepository._();

  @override
  int? id;

  String? name;

  String secretKey;

  _i1.UuidValue creatorId;

  _i2.AuthUser? creator;

  DateTime createdAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [StreamRoom]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  StreamRoom copyWith({
    int? id,
    String? name,
    String? secretKey,
    _i1.UuidValue? creatorId,
    _i2.AuthUser? creator,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StreamRoom',
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      'secretKey': secretKey,
      'creatorId': creatorId.toJson(),
      if (creator != null) 'creator': creator?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StreamRoom',
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      'secretKey': secretKey,
      'creatorId': creatorId.toJson(),
      if (creator != null) 'creator': creator?.toJsonForProtocol(),
      'createdAt': createdAt.toJson(),
    };
  }

  static StreamRoomInclude include({_i2.AuthUserInclude? creator}) {
    return StreamRoomInclude._(creator: creator);
  }

  static StreamRoomIncludeList includeList({
    _i1.WhereExpressionBuilder<StreamRoomTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StreamRoomTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StreamRoomTable>? orderByList,
    StreamRoomInclude? include,
  }) {
    return StreamRoomIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StreamRoom.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(StreamRoom.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StreamRoomImpl extends StreamRoom {
  _StreamRoomImpl({
    int? id,
    String? name,
    required String secretKey,
    required _i1.UuidValue creatorId,
    _i2.AuthUser? creator,
    DateTime? createdAt,
  }) : super._(
         id: id,
         name: name,
         secretKey: secretKey,
         creatorId: creatorId,
         creator: creator,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [StreamRoom]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  StreamRoom copyWith({
    Object? id = _Undefined,
    Object? name = _Undefined,
    String? secretKey,
    _i1.UuidValue? creatorId,
    Object? creator = _Undefined,
    DateTime? createdAt,
  }) {
    return StreamRoom(
      id: id is int? ? id : this.id,
      name: name is String? ? name : this.name,
      secretKey: secretKey ?? this.secretKey,
      creatorId: creatorId ?? this.creatorId,
      creator: creator is _i2.AuthUser? ? creator : this.creator?.copyWith(),
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class StreamRoomUpdateTable extends _i1.UpdateTable<StreamRoomTable> {
  StreamRoomUpdateTable(super.table);

  _i1.ColumnValue<String, String> name(String? value) => _i1.ColumnValue(
    table.name,
    value,
  );

  _i1.ColumnValue<String, String> secretKey(String value) => _i1.ColumnValue(
    table.secretKey,
    value,
  );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> creatorId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.creatorId,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );
}

class StreamRoomTable extends _i1.Table<int?> {
  StreamRoomTable({super.tableRelation}) : super(tableName: 'stream_room') {
    updateTable = StreamRoomUpdateTable(this);
    name = _i1.ColumnString(
      'name',
      this,
    );
    secretKey = _i1.ColumnString(
      'secretKey',
      this,
    );
    creatorId = _i1.ColumnUuid(
      'creatorId',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final StreamRoomUpdateTable updateTable;

  late final _i1.ColumnString name;

  late final _i1.ColumnString secretKey;

  late final _i1.ColumnUuid creatorId;

  _i2.AuthUserTable? _creator;

  late final _i1.ColumnDateTime createdAt;

  _i2.AuthUserTable get creator {
    if (_creator != null) return _creator!;
    _creator = _i1.createRelationTable(
      relationFieldName: 'creator',
      field: StreamRoom.t.creatorId,
      foreignField: _i2.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _creator!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    name,
    secretKey,
    creatorId,
    createdAt,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'creator') {
      return creator;
    }
    return null;
  }
}

class StreamRoomInclude extends _i1.IncludeObject {
  StreamRoomInclude._({_i2.AuthUserInclude? creator}) {
    _creator = creator;
  }

  _i2.AuthUserInclude? _creator;

  @override
  Map<String, _i1.Include?> get includes => {'creator': _creator};

  @override
  _i1.Table<int?> get table => StreamRoom.t;
}

class StreamRoomIncludeList extends _i1.IncludeList {
  StreamRoomIncludeList._({
    _i1.WhereExpressionBuilder<StreamRoomTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(StreamRoom.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => StreamRoom.t;
}

class StreamRoomRepository {
  const StreamRoomRepository._();

  final attachRow = const StreamRoomAttachRowRepository._();

  /// Returns a list of [StreamRoom]s matching the given query parameters.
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
  Future<List<StreamRoom>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<StreamRoomTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StreamRoomTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StreamRoomTable>? orderByList,
    _i1.Transaction? transaction,
    StreamRoomInclude? include,
  }) async {
    return session.db.find<StreamRoom>(
      where: where?.call(StreamRoom.t),
      orderBy: orderBy?.call(StreamRoom.t),
      orderByList: orderByList?.call(StreamRoom.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [StreamRoom] matching the given query parameters.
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
  Future<StreamRoom?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<StreamRoomTable>? where,
    int? offset,
    _i1.OrderByBuilder<StreamRoomTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StreamRoomTable>? orderByList,
    _i1.Transaction? transaction,
    StreamRoomInclude? include,
  }) async {
    return session.db.findFirstRow<StreamRoom>(
      where: where?.call(StreamRoom.t),
      orderBy: orderBy?.call(StreamRoom.t),
      orderByList: orderByList?.call(StreamRoom.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [StreamRoom] by its [id] or null if no such row exists.
  Future<StreamRoom?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    StreamRoomInclude? include,
  }) async {
    return session.db.findById<StreamRoom>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [StreamRoom]s in the list and returns the inserted rows.
  ///
  /// The returned [StreamRoom]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<StreamRoom>> insert(
    _i1.Session session,
    List<StreamRoom> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<StreamRoom>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [StreamRoom] and returns the inserted row.
  ///
  /// The returned [StreamRoom] will have its `id` field set.
  Future<StreamRoom> insertRow(
    _i1.Session session,
    StreamRoom row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<StreamRoom>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [StreamRoom]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<StreamRoom>> update(
    _i1.Session session,
    List<StreamRoom> rows, {
    _i1.ColumnSelections<StreamRoomTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<StreamRoom>(
      rows,
      columns: columns?.call(StreamRoom.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StreamRoom]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<StreamRoom> updateRow(
    _i1.Session session,
    StreamRoom row, {
    _i1.ColumnSelections<StreamRoomTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<StreamRoom>(
      row,
      columns: columns?.call(StreamRoom.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StreamRoom] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<StreamRoom?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<StreamRoomUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<StreamRoom>(
      id,
      columnValues: columnValues(StreamRoom.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [StreamRoom]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<StreamRoom>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<StreamRoomUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<StreamRoomTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StreamRoomTable>? orderBy,
    _i1.OrderByListBuilder<StreamRoomTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<StreamRoom>(
      columnValues: columnValues(StreamRoom.t.updateTable),
      where: where(StreamRoom.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StreamRoom.t),
      orderByList: orderByList?.call(StreamRoom.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [StreamRoom]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<StreamRoom>> delete(
    _i1.Session session,
    List<StreamRoom> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<StreamRoom>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [StreamRoom].
  Future<StreamRoom> deleteRow(
    _i1.Session session,
    StreamRoom row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<StreamRoom>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<StreamRoom>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<StreamRoomTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<StreamRoom>(
      where: where(StreamRoom.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<StreamRoomTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<StreamRoom>(
      where: where?.call(StreamRoom.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class StreamRoomAttachRowRepository {
  const StreamRoomAttachRowRepository._();

  /// Creates a relation between the given [StreamRoom] and [AuthUser]
  /// by setting the [StreamRoom]'s foreign key `creatorId` to refer to the [AuthUser].
  Future<void> creator(
    _i1.Session session,
    StreamRoom streamRoom,
    _i2.AuthUser creator, {
    _i1.Transaction? transaction,
  }) async {
    if (streamRoom.id == null) {
      throw ArgumentError.notNull('streamRoom.id');
    }
    if (creator.id == null) {
      throw ArgumentError.notNull('creator.id');
    }

    var $streamRoom = streamRoom.copyWith(creatorId: creator.id);
    await session.db.updateRow<StreamRoom>(
      $streamRoom,
      columns: [StreamRoom.t.creatorId],
      transaction: transaction,
    );
  }
}
