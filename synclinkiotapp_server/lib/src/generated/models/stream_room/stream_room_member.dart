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
import '../../models/stream_room/stream_room.dart' as _i2;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _i3;
import 'package:synclinkiotapp_server/src/generated/protocol.dart' as _i4;

abstract class StreamRoomMember
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  StreamRoomMember._({
    this.id,
    required this.roomId,
    this.room,
    required this.memberId,
    this.member,
    String? status,
    DateTime? joinedAt,
  }) : status = status ?? 'active',
       joinedAt = joinedAt ?? DateTime.now();

  factory StreamRoomMember({
    int? id,
    required int roomId,
    _i2.StreamRoom? room,
    required _i1.UuidValue memberId,
    _i3.AuthUser? member,
    String? status,
    DateTime? joinedAt,
  }) = _StreamRoomMemberImpl;

  factory StreamRoomMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return StreamRoomMember(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      room: jsonSerialization['room'] == null
          ? null
          : _i4.Protocol().deserialize<_i2.StreamRoom>(
              jsonSerialization['room'],
            ),
      memberId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['memberId'],
      ),
      member: jsonSerialization['member'] == null
          ? null
          : _i4.Protocol().deserialize<_i3.AuthUser>(
              jsonSerialization['member'],
            ),
      status: jsonSerialization['status'] as String?,
      joinedAt: jsonSerialization['joinedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['joinedAt']),
    );
  }

  static final t = StreamRoomMemberTable();

  static const db = StreamRoomMemberRepository._();

  @override
  int? id;

  int roomId;

  _i2.StreamRoom? room;

  _i1.UuidValue memberId;

  _i3.AuthUser? member;

  String status;

  DateTime joinedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [StreamRoomMember]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  StreamRoomMember copyWith({
    int? id,
    int? roomId,
    _i2.StreamRoom? room,
    _i1.UuidValue? memberId,
    _i3.AuthUser? member,
    String? status,
    DateTime? joinedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StreamRoomMember',
      if (id != null) 'id': id,
      'roomId': roomId,
      if (room != null) 'room': room?.toJson(),
      'memberId': memberId.toJson(),
      if (member != null) 'member': member?.toJson(),
      'status': status,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StreamRoomMember',
      if (id != null) 'id': id,
      'roomId': roomId,
      if (room != null) 'room': room?.toJsonForProtocol(),
      'memberId': memberId.toJson(),
      if (member != null) 'member': member?.toJsonForProtocol(),
      'status': status,
      'joinedAt': joinedAt.toJson(),
    };
  }

  static StreamRoomMemberInclude include({
    _i2.StreamRoomInclude? room,
    _i3.AuthUserInclude? member,
  }) {
    return StreamRoomMemberInclude._(
      room: room,
      member: member,
    );
  }

  static StreamRoomMemberIncludeList includeList({
    _i1.WhereExpressionBuilder<StreamRoomMemberTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StreamRoomMemberTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StreamRoomMemberTable>? orderByList,
    StreamRoomMemberInclude? include,
  }) {
    return StreamRoomMemberIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StreamRoomMember.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(StreamRoomMember.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StreamRoomMemberImpl extends StreamRoomMember {
  _StreamRoomMemberImpl({
    int? id,
    required int roomId,
    _i2.StreamRoom? room,
    required _i1.UuidValue memberId,
    _i3.AuthUser? member,
    String? status,
    DateTime? joinedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         room: room,
         memberId: memberId,
         member: member,
         status: status,
         joinedAt: joinedAt,
       );

  /// Returns a shallow copy of this [StreamRoomMember]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  StreamRoomMember copyWith({
    Object? id = _Undefined,
    int? roomId,
    Object? room = _Undefined,
    _i1.UuidValue? memberId,
    Object? member = _Undefined,
    String? status,
    DateTime? joinedAt,
  }) {
    return StreamRoomMember(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      room: room is _i2.StreamRoom? ? room : this.room?.copyWith(),
      memberId: memberId ?? this.memberId,
      member: member is _i3.AuthUser? ? member : this.member?.copyWith(),
      status: status ?? this.status,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }
}

class StreamRoomMemberUpdateTable
    extends _i1.UpdateTable<StreamRoomMemberTable> {
  StreamRoomMemberUpdateTable(super.table);

  _i1.ColumnValue<int, int> roomId(int value) => _i1.ColumnValue(
    table.roomId,
    value,
  );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> memberId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.memberId,
        value,
      );

  _i1.ColumnValue<String, String> status(String value) => _i1.ColumnValue(
    table.status,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> joinedAt(DateTime value) =>
      _i1.ColumnValue(
        table.joinedAt,
        value,
      );
}

class StreamRoomMemberTable extends _i1.Table<int?> {
  StreamRoomMemberTable({super.tableRelation})
    : super(tableName: 'stream_room_member') {
    updateTable = StreamRoomMemberUpdateTable(this);
    roomId = _i1.ColumnInt(
      'roomId',
      this,
    );
    memberId = _i1.ColumnUuid(
      'memberId',
      this,
    );
    status = _i1.ColumnString(
      'status',
      this,
      hasDefault: true,
    );
    joinedAt = _i1.ColumnDateTime(
      'joinedAt',
      this,
      hasDefault: true,
    );
  }

  late final StreamRoomMemberUpdateTable updateTable;

  late final _i1.ColumnInt roomId;

  _i2.StreamRoomTable? _room;

  late final _i1.ColumnUuid memberId;

  _i3.AuthUserTable? _member;

  late final _i1.ColumnString status;

  late final _i1.ColumnDateTime joinedAt;

  _i2.StreamRoomTable get room {
    if (_room != null) return _room!;
    _room = _i1.createRelationTable(
      relationFieldName: 'room',
      field: StreamRoomMember.t.roomId,
      foreignField: _i2.StreamRoom.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.StreamRoomTable(tableRelation: foreignTableRelation),
    );
    return _room!;
  }

  _i3.AuthUserTable get member {
    if (_member != null) return _member!;
    _member = _i1.createRelationTable(
      relationFieldName: 'member',
      field: StreamRoomMember.t.memberId,
      foreignField: _i3.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i3.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _member!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    roomId,
    memberId,
    status,
    joinedAt,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'room') {
      return room;
    }
    if (relationField == 'member') {
      return member;
    }
    return null;
  }
}

class StreamRoomMemberInclude extends _i1.IncludeObject {
  StreamRoomMemberInclude._({
    _i2.StreamRoomInclude? room,
    _i3.AuthUserInclude? member,
  }) {
    _room = room;
    _member = member;
  }

  _i2.StreamRoomInclude? _room;

  _i3.AuthUserInclude? _member;

  @override
  Map<String, _i1.Include?> get includes => {
    'room': _room,
    'member': _member,
  };

  @override
  _i1.Table<int?> get table => StreamRoomMember.t;
}

class StreamRoomMemberIncludeList extends _i1.IncludeList {
  StreamRoomMemberIncludeList._({
    _i1.WhereExpressionBuilder<StreamRoomMemberTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(StreamRoomMember.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => StreamRoomMember.t;
}

class StreamRoomMemberRepository {
  const StreamRoomMemberRepository._();

  final attachRow = const StreamRoomMemberAttachRowRepository._();

  /// Returns a list of [StreamRoomMember]s matching the given query parameters.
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
  Future<List<StreamRoomMember>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<StreamRoomMemberTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StreamRoomMemberTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StreamRoomMemberTable>? orderByList,
    _i1.Transaction? transaction,
    StreamRoomMemberInclude? include,
  }) async {
    return session.db.find<StreamRoomMember>(
      where: where?.call(StreamRoomMember.t),
      orderBy: orderBy?.call(StreamRoomMember.t),
      orderByList: orderByList?.call(StreamRoomMember.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [StreamRoomMember] matching the given query parameters.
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
  Future<StreamRoomMember?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<StreamRoomMemberTable>? where,
    int? offset,
    _i1.OrderByBuilder<StreamRoomMemberTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StreamRoomMemberTable>? orderByList,
    _i1.Transaction? transaction,
    StreamRoomMemberInclude? include,
  }) async {
    return session.db.findFirstRow<StreamRoomMember>(
      where: where?.call(StreamRoomMember.t),
      orderBy: orderBy?.call(StreamRoomMember.t),
      orderByList: orderByList?.call(StreamRoomMember.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [StreamRoomMember] by its [id] or null if no such row exists.
  Future<StreamRoomMember?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    StreamRoomMemberInclude? include,
  }) async {
    return session.db.findById<StreamRoomMember>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [StreamRoomMember]s in the list and returns the inserted rows.
  ///
  /// The returned [StreamRoomMember]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<StreamRoomMember>> insert(
    _i1.Session session,
    List<StreamRoomMember> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<StreamRoomMember>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [StreamRoomMember] and returns the inserted row.
  ///
  /// The returned [StreamRoomMember] will have its `id` field set.
  Future<StreamRoomMember> insertRow(
    _i1.Session session,
    StreamRoomMember row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<StreamRoomMember>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [StreamRoomMember]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<StreamRoomMember>> update(
    _i1.Session session,
    List<StreamRoomMember> rows, {
    _i1.ColumnSelections<StreamRoomMemberTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<StreamRoomMember>(
      rows,
      columns: columns?.call(StreamRoomMember.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StreamRoomMember]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<StreamRoomMember> updateRow(
    _i1.Session session,
    StreamRoomMember row, {
    _i1.ColumnSelections<StreamRoomMemberTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<StreamRoomMember>(
      row,
      columns: columns?.call(StreamRoomMember.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StreamRoomMember] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<StreamRoomMember?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<StreamRoomMemberUpdateTable>
    columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<StreamRoomMember>(
      id,
      columnValues: columnValues(StreamRoomMember.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [StreamRoomMember]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<StreamRoomMember>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<StreamRoomMemberUpdateTable>
    columnValues,
    required _i1.WhereExpressionBuilder<StreamRoomMemberTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StreamRoomMemberTable>? orderBy,
    _i1.OrderByListBuilder<StreamRoomMemberTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<StreamRoomMember>(
      columnValues: columnValues(StreamRoomMember.t.updateTable),
      where: where(StreamRoomMember.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StreamRoomMember.t),
      orderByList: orderByList?.call(StreamRoomMember.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [StreamRoomMember]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<StreamRoomMember>> delete(
    _i1.Session session,
    List<StreamRoomMember> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<StreamRoomMember>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [StreamRoomMember].
  Future<StreamRoomMember> deleteRow(
    _i1.Session session,
    StreamRoomMember row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<StreamRoomMember>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<StreamRoomMember>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<StreamRoomMemberTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<StreamRoomMember>(
      where: where(StreamRoomMember.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<StreamRoomMemberTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<StreamRoomMember>(
      where: where?.call(StreamRoomMember.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class StreamRoomMemberAttachRowRepository {
  const StreamRoomMemberAttachRowRepository._();

  /// Creates a relation between the given [StreamRoomMember] and [StreamRoom]
  /// by setting the [StreamRoomMember]'s foreign key `roomId` to refer to the [StreamRoom].
  Future<void> room(
    _i1.Session session,
    StreamRoomMember streamRoomMember,
    _i2.StreamRoom room, {
    _i1.Transaction? transaction,
  }) async {
    if (streamRoomMember.id == null) {
      throw ArgumentError.notNull('streamRoomMember.id');
    }
    if (room.id == null) {
      throw ArgumentError.notNull('room.id');
    }

    var $streamRoomMember = streamRoomMember.copyWith(roomId: room.id);
    await session.db.updateRow<StreamRoomMember>(
      $streamRoomMember,
      columns: [StreamRoomMember.t.roomId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [StreamRoomMember] and [AuthUser]
  /// by setting the [StreamRoomMember]'s foreign key `memberId` to refer to the [AuthUser].
  Future<void> member(
    _i1.Session session,
    StreamRoomMember streamRoomMember,
    _i3.AuthUser member, {
    _i1.Transaction? transaction,
  }) async {
    if (streamRoomMember.id == null) {
      throw ArgumentError.notNull('streamRoomMember.id');
    }
    if (member.id == null) {
      throw ArgumentError.notNull('member.id');
    }

    var $streamRoomMember = streamRoomMember.copyWith(memberId: member.id);
    await session.db.updateRow<StreamRoomMember>(
      $streamRoomMember,
      columns: [StreamRoomMember.t.memberId],
      transaction: transaction,
    );
  }
}
