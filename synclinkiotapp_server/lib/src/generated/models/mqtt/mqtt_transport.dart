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
import '../../models/mqtt/mqtt_message_headers.dart' as _i2;
import 'package:synclinkiotapp_server/src/generated/protocol.dart' as _i3;

abstract class MqttTransport
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  MqttTransport._({
    this.id,
    required this.topic,
    String? cmd,
    required this.headers,
    required this.payload,
  }) : cmd = cmd ?? '';

  factory MqttTransport({
    int? id,
    required String topic,
    String? cmd,
    required _i2.MqttMessageHeaders headers,
    required String payload,
  }) = _MqttTransportImpl;

  factory MqttTransport.fromJson(Map<String, dynamic> jsonSerialization) {
    return MqttTransport(
      id: jsonSerialization['id'] as int?,
      topic: jsonSerialization['topic'] as String,
      cmd: jsonSerialization['cmd'] as String?,
      headers: _i3.Protocol().deserialize<_i2.MqttMessageHeaders>(
        jsonSerialization['headers'],
      ),
      payload: jsonSerialization['payload'] as String,
    );
  }

  static final t = MqttTransportTable();

  static const db = MqttTransportRepository._();

  @override
  int? id;

  String topic;

  String cmd;

  _i2.MqttMessageHeaders headers;

  String payload;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [MqttTransport]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  MqttTransport copyWith({
    int? id,
    String? topic,
    String? cmd,
    _i2.MqttMessageHeaders? headers,
    String? payload,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MqttTransport',
      if (id != null) 'id': id,
      'topic': topic,
      'cmd': cmd,
      'headers': headers.toJson(),
      'payload': payload,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MqttTransport',
      if (id != null) 'id': id,
      'topic': topic,
      'cmd': cmd,
      'headers': headers.toJsonForProtocol(),
      'payload': payload,
    };
  }

  static MqttTransportInclude include() {
    return MqttTransportInclude._();
  }

  static MqttTransportIncludeList includeList({
    _i1.WhereExpressionBuilder<MqttTransportTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<MqttTransportTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<MqttTransportTable>? orderByList,
    MqttTransportInclude? include,
  }) {
    return MqttTransportIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MqttTransport.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(MqttTransport.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MqttTransportImpl extends MqttTransport {
  _MqttTransportImpl({
    int? id,
    required String topic,
    String? cmd,
    required _i2.MqttMessageHeaders headers,
    required String payload,
  }) : super._(
         id: id,
         topic: topic,
         cmd: cmd,
         headers: headers,
         payload: payload,
       );

  /// Returns a shallow copy of this [MqttTransport]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  MqttTransport copyWith({
    Object? id = _Undefined,
    String? topic,
    String? cmd,
    _i2.MqttMessageHeaders? headers,
    String? payload,
  }) {
    return MqttTransport(
      id: id is int? ? id : this.id,
      topic: topic ?? this.topic,
      cmd: cmd ?? this.cmd,
      headers: headers ?? this.headers.copyWith(),
      payload: payload ?? this.payload,
    );
  }
}

class MqttTransportUpdateTable extends _i1.UpdateTable<MqttTransportTable> {
  MqttTransportUpdateTable(super.table);

  _i1.ColumnValue<String, String> topic(String value) => _i1.ColumnValue(
    table.topic,
    value,
  );

  _i1.ColumnValue<String, String> cmd(String value) => _i1.ColumnValue(
    table.cmd,
    value,
  );

  _i1.ColumnValue<_i2.MqttMessageHeaders, _i2.MqttMessageHeaders> headers(
    _i2.MqttMessageHeaders value,
  ) => _i1.ColumnValue(
    table.headers,
    value,
  );

  _i1.ColumnValue<String, String> payload(String value) => _i1.ColumnValue(
    table.payload,
    value,
  );
}

class MqttTransportTable extends _i1.Table<int?> {
  MqttTransportTable({super.tableRelation})
    : super(tableName: 'mqtt_transport') {
    updateTable = MqttTransportUpdateTable(this);
    topic = _i1.ColumnString(
      'topic',
      this,
    );
    cmd = _i1.ColumnString(
      'cmd',
      this,
      hasDefault: true,
    );
    headers = _i1.ColumnSerializable<_i2.MqttMessageHeaders>(
      'headers',
      this,
    );
    payload = _i1.ColumnString(
      'payload',
      this,
    );
  }

  late final MqttTransportUpdateTable updateTable;

  late final _i1.ColumnString topic;

  late final _i1.ColumnString cmd;

  late final _i1.ColumnSerializable<_i2.MqttMessageHeaders> headers;

  late final _i1.ColumnString payload;

  @override
  List<_i1.Column> get columns => [
    id,
    topic,
    cmd,
    headers,
    payload,
  ];
}

class MqttTransportInclude extends _i1.IncludeObject {
  MqttTransportInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => MqttTransport.t;
}

class MqttTransportIncludeList extends _i1.IncludeList {
  MqttTransportIncludeList._({
    _i1.WhereExpressionBuilder<MqttTransportTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(MqttTransport.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => MqttTransport.t;
}

class MqttTransportRepository {
  const MqttTransportRepository._();

  /// Returns a list of [MqttTransport]s matching the given query parameters.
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
  Future<List<MqttTransport>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<MqttTransportTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<MqttTransportTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<MqttTransportTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<MqttTransport>(
      where: where?.call(MqttTransport.t),
      orderBy: orderBy?.call(MqttTransport.t),
      orderByList: orderByList?.call(MqttTransport.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [MqttTransport] matching the given query parameters.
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
  Future<MqttTransport?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<MqttTransportTable>? where,
    int? offset,
    _i1.OrderByBuilder<MqttTransportTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<MqttTransportTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<MqttTransport>(
      where: where?.call(MqttTransport.t),
      orderBy: orderBy?.call(MqttTransport.t),
      orderByList: orderByList?.call(MqttTransport.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [MqttTransport] by its [id] or null if no such row exists.
  Future<MqttTransport?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<MqttTransport>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [MqttTransport]s in the list and returns the inserted rows.
  ///
  /// The returned [MqttTransport]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<MqttTransport>> insert(
    _i1.Session session,
    List<MqttTransport> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<MqttTransport>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [MqttTransport] and returns the inserted row.
  ///
  /// The returned [MqttTransport] will have its `id` field set.
  Future<MqttTransport> insertRow(
    _i1.Session session,
    MqttTransport row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<MqttTransport>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [MqttTransport]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<MqttTransport>> update(
    _i1.Session session,
    List<MqttTransport> rows, {
    _i1.ColumnSelections<MqttTransportTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<MqttTransport>(
      rows,
      columns: columns?.call(MqttTransport.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MqttTransport]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<MqttTransport> updateRow(
    _i1.Session session,
    MqttTransport row, {
    _i1.ColumnSelections<MqttTransportTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<MqttTransport>(
      row,
      columns: columns?.call(MqttTransport.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MqttTransport] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<MqttTransport?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<MqttTransportUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<MqttTransport>(
      id,
      columnValues: columnValues(MqttTransport.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [MqttTransport]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<MqttTransport>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<MqttTransportUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<MqttTransportTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<MqttTransportTable>? orderBy,
    _i1.OrderByListBuilder<MqttTransportTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<MqttTransport>(
      columnValues: columnValues(MqttTransport.t.updateTable),
      where: where(MqttTransport.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MqttTransport.t),
      orderByList: orderByList?.call(MqttTransport.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [MqttTransport]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<MqttTransport>> delete(
    _i1.Session session,
    List<MqttTransport> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<MqttTransport>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [MqttTransport].
  Future<MqttTransport> deleteRow(
    _i1.Session session,
    MqttTransport row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<MqttTransport>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<MqttTransport>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<MqttTransportTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<MqttTransport>(
      where: where(MqttTransport.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<MqttTransportTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<MqttTransport>(
      where: where?.call(MqttTransport.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
