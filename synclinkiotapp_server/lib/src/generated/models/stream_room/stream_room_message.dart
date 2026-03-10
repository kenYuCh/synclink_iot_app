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
import '../../models/file/stored_file.dart' as _i4;
import 'package:synclinkiotapp_server/src/generated/protocol.dart' as _i5;

abstract class StreamRoomMessage
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  StreamRoomMessage._({
    this.id,
    required this.roomId,
    this.room,
    required this.senderId,
    this.sender,
    required this.content,
    required this.fileId,
    this.file,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory StreamRoomMessage({
    int? id,
    required int roomId,
    _i2.StreamRoom? room,
    required _i1.UuidValue senderId,
    _i3.AuthUser? sender,
    required String content,
    required int fileId,
    _i4.StoredFile? file,
    DateTime? createdAt,
  }) = _StreamRoomMessageImpl;

  factory StreamRoomMessage.fromJson(Map<String, dynamic> jsonSerialization) {
    return StreamRoomMessage(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      room: jsonSerialization['room'] == null
          ? null
          : _i5.Protocol().deserialize<_i2.StreamRoom>(
              jsonSerialization['room'],
            ),
      senderId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['senderId'],
      ),
      sender: jsonSerialization['sender'] == null
          ? null
          : _i5.Protocol().deserialize<_i3.AuthUser>(
              jsonSerialization['sender'],
            ),
      content: jsonSerialization['content'] as String,
      fileId: jsonSerialization['fileId'] as int,
      file: jsonSerialization['file'] == null
          ? null
          : _i5.Protocol().deserialize<_i4.StoredFile>(
              jsonSerialization['file'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = StreamRoomMessageTable();

  static const db = StreamRoomMessageRepository._();

  @override
  int? id;

  int roomId;

  _i2.StreamRoom? room;

  _i1.UuidValue senderId;

  _i3.AuthUser? sender;

  String content;

  int fileId;

  _i4.StoredFile? file;

  DateTime createdAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [StreamRoomMessage]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  StreamRoomMessage copyWith({
    int? id,
    int? roomId,
    _i2.StreamRoom? room,
    _i1.UuidValue? senderId,
    _i3.AuthUser? sender,
    String? content,
    int? fileId,
    _i4.StoredFile? file,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StreamRoomMessage',
      if (id != null) 'id': id,
      'roomId': roomId,
      if (room != null) 'room': room?.toJson(),
      'senderId': senderId.toJson(),
      if (sender != null) 'sender': sender?.toJson(),
      'content': content,
      'fileId': fileId,
      if (file != null) 'file': file?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StreamRoomMessage',
      if (id != null) 'id': id,
      'roomId': roomId,
      if (room != null) 'room': room?.toJsonForProtocol(),
      'senderId': senderId.toJson(),
      if (sender != null) 'sender': sender?.toJsonForProtocol(),
      'content': content,
      'fileId': fileId,
      if (file != null) 'file': file?.toJsonForProtocol(),
      'createdAt': createdAt.toJson(),
    };
  }

  static StreamRoomMessageInclude include({
    _i2.StreamRoomInclude? room,
    _i3.AuthUserInclude? sender,
    _i4.StoredFileInclude? file,
  }) {
    return StreamRoomMessageInclude._(
      room: room,
      sender: sender,
      file: file,
    );
  }

  static StreamRoomMessageIncludeList includeList({
    _i1.WhereExpressionBuilder<StreamRoomMessageTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StreamRoomMessageTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StreamRoomMessageTable>? orderByList,
    StreamRoomMessageInclude? include,
  }) {
    return StreamRoomMessageIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StreamRoomMessage.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(StreamRoomMessage.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StreamRoomMessageImpl extends StreamRoomMessage {
  _StreamRoomMessageImpl({
    int? id,
    required int roomId,
    _i2.StreamRoom? room,
    required _i1.UuidValue senderId,
    _i3.AuthUser? sender,
    required String content,
    required int fileId,
    _i4.StoredFile? file,
    DateTime? createdAt,
  }) : super._(
         id: id,
         roomId: roomId,
         room: room,
         senderId: senderId,
         sender: sender,
         content: content,
         fileId: fileId,
         file: file,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [StreamRoomMessage]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  StreamRoomMessage copyWith({
    Object? id = _Undefined,
    int? roomId,
    Object? room = _Undefined,
    _i1.UuidValue? senderId,
    Object? sender = _Undefined,
    String? content,
    int? fileId,
    Object? file = _Undefined,
    DateTime? createdAt,
  }) {
    return StreamRoomMessage(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      room: room is _i2.StreamRoom? ? room : this.room?.copyWith(),
      senderId: senderId ?? this.senderId,
      sender: sender is _i3.AuthUser? ? sender : this.sender?.copyWith(),
      content: content ?? this.content,
      fileId: fileId ?? this.fileId,
      file: file is _i4.StoredFile? ? file : this.file?.copyWith(),
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class StreamRoomMessageUpdateTable
    extends _i1.UpdateTable<StreamRoomMessageTable> {
  StreamRoomMessageUpdateTable(super.table);

  _i1.ColumnValue<int, int> roomId(int value) => _i1.ColumnValue(
    table.roomId,
    value,
  );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> senderId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.senderId,
        value,
      );

  _i1.ColumnValue<String, String> content(String value) => _i1.ColumnValue(
    table.content,
    value,
  );

  _i1.ColumnValue<int, int> fileId(int value) => _i1.ColumnValue(
    table.fileId,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );
}

class StreamRoomMessageTable extends _i1.Table<int?> {
  StreamRoomMessageTable({super.tableRelation})
    : super(tableName: 'stream_room_message') {
    updateTable = StreamRoomMessageUpdateTable(this);
    roomId = _i1.ColumnInt(
      'roomId',
      this,
    );
    senderId = _i1.ColumnUuid(
      'senderId',
      this,
    );
    content = _i1.ColumnString(
      'content',
      this,
    );
    fileId = _i1.ColumnInt(
      'fileId',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final StreamRoomMessageUpdateTable updateTable;

  late final _i1.ColumnInt roomId;

  _i2.StreamRoomTable? _room;

  late final _i1.ColumnUuid senderId;

  _i3.AuthUserTable? _sender;

  late final _i1.ColumnString content;

  late final _i1.ColumnInt fileId;

  _i4.StoredFileTable? _file;

  late final _i1.ColumnDateTime createdAt;

  _i2.StreamRoomTable get room {
    if (_room != null) return _room!;
    _room = _i1.createRelationTable(
      relationFieldName: 'room',
      field: StreamRoomMessage.t.roomId,
      foreignField: _i2.StreamRoom.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.StreamRoomTable(tableRelation: foreignTableRelation),
    );
    return _room!;
  }

  _i3.AuthUserTable get sender {
    if (_sender != null) return _sender!;
    _sender = _i1.createRelationTable(
      relationFieldName: 'sender',
      field: StreamRoomMessage.t.senderId,
      foreignField: _i3.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i3.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _sender!;
  }

  _i4.StoredFileTable get file {
    if (_file != null) return _file!;
    _file = _i1.createRelationTable(
      relationFieldName: 'file',
      field: StreamRoomMessage.t.fileId,
      foreignField: _i4.StoredFile.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i4.StoredFileTable(tableRelation: foreignTableRelation),
    );
    return _file!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    roomId,
    senderId,
    content,
    fileId,
    createdAt,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'room') {
      return room;
    }
    if (relationField == 'sender') {
      return sender;
    }
    if (relationField == 'file') {
      return file;
    }
    return null;
  }
}

class StreamRoomMessageInclude extends _i1.IncludeObject {
  StreamRoomMessageInclude._({
    _i2.StreamRoomInclude? room,
    _i3.AuthUserInclude? sender,
    _i4.StoredFileInclude? file,
  }) {
    _room = room;
    _sender = sender;
    _file = file;
  }

  _i2.StreamRoomInclude? _room;

  _i3.AuthUserInclude? _sender;

  _i4.StoredFileInclude? _file;

  @override
  Map<String, _i1.Include?> get includes => {
    'room': _room,
    'sender': _sender,
    'file': _file,
  };

  @override
  _i1.Table<int?> get table => StreamRoomMessage.t;
}

class StreamRoomMessageIncludeList extends _i1.IncludeList {
  StreamRoomMessageIncludeList._({
    _i1.WhereExpressionBuilder<StreamRoomMessageTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(StreamRoomMessage.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => StreamRoomMessage.t;
}

class StreamRoomMessageRepository {
  const StreamRoomMessageRepository._();

  final attachRow = const StreamRoomMessageAttachRowRepository._();

  /// Returns a list of [StreamRoomMessage]s matching the given query parameters.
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
  Future<List<StreamRoomMessage>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<StreamRoomMessageTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StreamRoomMessageTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StreamRoomMessageTable>? orderByList,
    _i1.Transaction? transaction,
    StreamRoomMessageInclude? include,
  }) async {
    return session.db.find<StreamRoomMessage>(
      where: where?.call(StreamRoomMessage.t),
      orderBy: orderBy?.call(StreamRoomMessage.t),
      orderByList: orderByList?.call(StreamRoomMessage.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [StreamRoomMessage] matching the given query parameters.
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
  Future<StreamRoomMessage?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<StreamRoomMessageTable>? where,
    int? offset,
    _i1.OrderByBuilder<StreamRoomMessageTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StreamRoomMessageTable>? orderByList,
    _i1.Transaction? transaction,
    StreamRoomMessageInclude? include,
  }) async {
    return session.db.findFirstRow<StreamRoomMessage>(
      where: where?.call(StreamRoomMessage.t),
      orderBy: orderBy?.call(StreamRoomMessage.t),
      orderByList: orderByList?.call(StreamRoomMessage.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [StreamRoomMessage] by its [id] or null if no such row exists.
  Future<StreamRoomMessage?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    StreamRoomMessageInclude? include,
  }) async {
    return session.db.findById<StreamRoomMessage>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [StreamRoomMessage]s in the list and returns the inserted rows.
  ///
  /// The returned [StreamRoomMessage]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<StreamRoomMessage>> insert(
    _i1.Session session,
    List<StreamRoomMessage> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<StreamRoomMessage>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [StreamRoomMessage] and returns the inserted row.
  ///
  /// The returned [StreamRoomMessage] will have its `id` field set.
  Future<StreamRoomMessage> insertRow(
    _i1.Session session,
    StreamRoomMessage row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<StreamRoomMessage>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [StreamRoomMessage]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<StreamRoomMessage>> update(
    _i1.Session session,
    List<StreamRoomMessage> rows, {
    _i1.ColumnSelections<StreamRoomMessageTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<StreamRoomMessage>(
      rows,
      columns: columns?.call(StreamRoomMessage.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StreamRoomMessage]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<StreamRoomMessage> updateRow(
    _i1.Session session,
    StreamRoomMessage row, {
    _i1.ColumnSelections<StreamRoomMessageTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<StreamRoomMessage>(
      row,
      columns: columns?.call(StreamRoomMessage.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StreamRoomMessage] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<StreamRoomMessage?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<StreamRoomMessageUpdateTable>
    columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<StreamRoomMessage>(
      id,
      columnValues: columnValues(StreamRoomMessage.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [StreamRoomMessage]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<StreamRoomMessage>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<StreamRoomMessageUpdateTable>
    columnValues,
    required _i1.WhereExpressionBuilder<StreamRoomMessageTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StreamRoomMessageTable>? orderBy,
    _i1.OrderByListBuilder<StreamRoomMessageTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<StreamRoomMessage>(
      columnValues: columnValues(StreamRoomMessage.t.updateTable),
      where: where(StreamRoomMessage.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StreamRoomMessage.t),
      orderByList: orderByList?.call(StreamRoomMessage.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [StreamRoomMessage]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<StreamRoomMessage>> delete(
    _i1.Session session,
    List<StreamRoomMessage> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<StreamRoomMessage>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [StreamRoomMessage].
  Future<StreamRoomMessage> deleteRow(
    _i1.Session session,
    StreamRoomMessage row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<StreamRoomMessage>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<StreamRoomMessage>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<StreamRoomMessageTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<StreamRoomMessage>(
      where: where(StreamRoomMessage.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<StreamRoomMessageTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<StreamRoomMessage>(
      where: where?.call(StreamRoomMessage.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class StreamRoomMessageAttachRowRepository {
  const StreamRoomMessageAttachRowRepository._();

  /// Creates a relation between the given [StreamRoomMessage] and [StreamRoom]
  /// by setting the [StreamRoomMessage]'s foreign key `roomId` to refer to the [StreamRoom].
  Future<void> room(
    _i1.Session session,
    StreamRoomMessage streamRoomMessage,
    _i2.StreamRoom room, {
    _i1.Transaction? transaction,
  }) async {
    if (streamRoomMessage.id == null) {
      throw ArgumentError.notNull('streamRoomMessage.id');
    }
    if (room.id == null) {
      throw ArgumentError.notNull('room.id');
    }

    var $streamRoomMessage = streamRoomMessage.copyWith(roomId: room.id);
    await session.db.updateRow<StreamRoomMessage>(
      $streamRoomMessage,
      columns: [StreamRoomMessage.t.roomId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [StreamRoomMessage] and [AuthUser]
  /// by setting the [StreamRoomMessage]'s foreign key `senderId` to refer to the [AuthUser].
  Future<void> sender(
    _i1.Session session,
    StreamRoomMessage streamRoomMessage,
    _i3.AuthUser sender, {
    _i1.Transaction? transaction,
  }) async {
    if (streamRoomMessage.id == null) {
      throw ArgumentError.notNull('streamRoomMessage.id');
    }
    if (sender.id == null) {
      throw ArgumentError.notNull('sender.id');
    }

    var $streamRoomMessage = streamRoomMessage.copyWith(senderId: sender.id);
    await session.db.updateRow<StreamRoomMessage>(
      $streamRoomMessage,
      columns: [StreamRoomMessage.t.senderId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [StreamRoomMessage] and [StoredFile]
  /// by setting the [StreamRoomMessage]'s foreign key `fileId` to refer to the [StoredFile].
  Future<void> file(
    _i1.Session session,
    StreamRoomMessage streamRoomMessage,
    _i4.StoredFile file, {
    _i1.Transaction? transaction,
  }) async {
    if (streamRoomMessage.id == null) {
      throw ArgumentError.notNull('streamRoomMessage.id');
    }
    if (file.id == null) {
      throw ArgumentError.notNull('file.id');
    }

    var $streamRoomMessage = streamRoomMessage.copyWith(fileId: file.id);
    await session.db.updateRow<StreamRoomMessage>(
      $streamRoomMessage,
      columns: [StreamRoomMessage.t.fileId],
      transaction: transaction,
    );
  }
}
