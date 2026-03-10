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

abstract class DeviceShare
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  DeviceShare._({
    this.id,
    required this.ownerIdId,
    this.ownerId,
    required this.receiverIdId,
    this.receiverId,
    required this.deviceId,
    String? accessLevel,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : accessLevel = accessLevel ?? 'editor',
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory DeviceShare({
    int? id,
    required _i1.UuidValue ownerIdId,
    _i2.AuthUser? ownerId,
    required _i1.UuidValue receiverIdId,
    _i2.AuthUser? receiverId,
    required int deviceId,
    String? accessLevel,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _DeviceShareImpl;

  factory DeviceShare.fromJson(Map<String, dynamic> jsonSerialization) {
    return DeviceShare(
      id: jsonSerialization['id'] as int?,
      ownerIdId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['ownerIdId'],
      ),
      ownerId: jsonSerialization['ownerId'] == null
          ? null
          : _i3.Protocol().deserialize<_i2.AuthUser>(
              jsonSerialization['ownerId'],
            ),
      receiverIdId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['receiverIdId'],
      ),
      receiverId: jsonSerialization['receiverId'] == null
          ? null
          : _i3.Protocol().deserialize<_i2.AuthUser>(
              jsonSerialization['receiverId'],
            ),
      deviceId: jsonSerialization['deviceId'] as int,
      accessLevel: jsonSerialization['accessLevel'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = DeviceShareTable();

  static const db = DeviceShareRepository._();

  @override
  int? id;

  _i1.UuidValue ownerIdId;

  _i2.AuthUser? ownerId;

  _i1.UuidValue receiverIdId;

  _i2.AuthUser? receiverId;

  int deviceId;

  String accessLevel;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [DeviceShare]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  DeviceShare copyWith({
    int? id,
    _i1.UuidValue? ownerIdId,
    _i2.AuthUser? ownerId,
    _i1.UuidValue? receiverIdId,
    _i2.AuthUser? receiverId,
    int? deviceId,
    String? accessLevel,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DeviceShare',
      if (id != null) 'id': id,
      'ownerIdId': ownerIdId.toJson(),
      if (ownerId != null) 'ownerId': ownerId?.toJson(),
      'receiverIdId': receiverIdId.toJson(),
      if (receiverId != null) 'receiverId': receiverId?.toJson(),
      'deviceId': deviceId,
      'accessLevel': accessLevel,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DeviceShare',
      if (id != null) 'id': id,
      'ownerIdId': ownerIdId.toJson(),
      if (ownerId != null) 'ownerId': ownerId?.toJsonForProtocol(),
      'receiverIdId': receiverIdId.toJson(),
      if (receiverId != null) 'receiverId': receiverId?.toJsonForProtocol(),
      'deviceId': deviceId,
      'accessLevel': accessLevel,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static DeviceShareInclude include({
    _i2.AuthUserInclude? ownerId,
    _i2.AuthUserInclude? receiverId,
  }) {
    return DeviceShareInclude._(
      ownerId: ownerId,
      receiverId: receiverId,
    );
  }

  static DeviceShareIncludeList includeList({
    _i1.WhereExpressionBuilder<DeviceShareTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<DeviceShareTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<DeviceShareTable>? orderByList,
    DeviceShareInclude? include,
  }) {
    return DeviceShareIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DeviceShare.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(DeviceShare.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DeviceShareImpl extends DeviceShare {
  _DeviceShareImpl({
    int? id,
    required _i1.UuidValue ownerIdId,
    _i2.AuthUser? ownerId,
    required _i1.UuidValue receiverIdId,
    _i2.AuthUser? receiverId,
    required int deviceId,
    String? accessLevel,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         ownerIdId: ownerIdId,
         ownerId: ownerId,
         receiverIdId: receiverIdId,
         receiverId: receiverId,
         deviceId: deviceId,
         accessLevel: accessLevel,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [DeviceShare]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  DeviceShare copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? ownerIdId,
    Object? ownerId = _Undefined,
    _i1.UuidValue? receiverIdId,
    Object? receiverId = _Undefined,
    int? deviceId,
    String? accessLevel,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return DeviceShare(
      id: id is int? ? id : this.id,
      ownerIdId: ownerIdId ?? this.ownerIdId,
      ownerId: ownerId is _i2.AuthUser? ? ownerId : this.ownerId?.copyWith(),
      receiverIdId: receiverIdId ?? this.receiverIdId,
      receiverId: receiverId is _i2.AuthUser?
          ? receiverId
          : this.receiverId?.copyWith(),
      deviceId: deviceId ?? this.deviceId,
      accessLevel: accessLevel ?? this.accessLevel,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class DeviceShareUpdateTable extends _i1.UpdateTable<DeviceShareTable> {
  DeviceShareUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> ownerIdId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.ownerIdId,
    value,
  );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> receiverIdId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.receiverIdId,
    value,
  );

  _i1.ColumnValue<int, int> deviceId(int value) => _i1.ColumnValue(
    table.deviceId,
    value,
  );

  _i1.ColumnValue<String, String> accessLevel(String value) => _i1.ColumnValue(
    table.accessLevel,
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

class DeviceShareTable extends _i1.Table<int?> {
  DeviceShareTable({super.tableRelation}) : super(tableName: 'device_share') {
    updateTable = DeviceShareUpdateTable(this);
    ownerIdId = _i1.ColumnUuid(
      'ownerIdId',
      this,
    );
    receiverIdId = _i1.ColumnUuid(
      'receiverIdId',
      this,
    );
    deviceId = _i1.ColumnInt(
      'deviceId',
      this,
    );
    accessLevel = _i1.ColumnString(
      'accessLevel',
      this,
      hasDefault: true,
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

  late final DeviceShareUpdateTable updateTable;

  late final _i1.ColumnUuid ownerIdId;

  _i2.AuthUserTable? _ownerId;

  late final _i1.ColumnUuid receiverIdId;

  _i2.AuthUserTable? _receiverId;

  late final _i1.ColumnInt deviceId;

  late final _i1.ColumnString accessLevel;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  _i2.AuthUserTable get ownerId {
    if (_ownerId != null) return _ownerId!;
    _ownerId = _i1.createRelationTable(
      relationFieldName: 'ownerId',
      field: DeviceShare.t.ownerIdId,
      foreignField: _i2.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _ownerId!;
  }

  _i2.AuthUserTable get receiverId {
    if (_receiverId != null) return _receiverId!;
    _receiverId = _i1.createRelationTable(
      relationFieldName: 'receiverId',
      field: DeviceShare.t.receiverIdId,
      foreignField: _i2.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _receiverId!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    ownerIdId,
    receiverIdId,
    deviceId,
    accessLevel,
    createdAt,
    updatedAt,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'ownerId') {
      return ownerId;
    }
    if (relationField == 'receiverId') {
      return receiverId;
    }
    return null;
  }
}

class DeviceShareInclude extends _i1.IncludeObject {
  DeviceShareInclude._({
    _i2.AuthUserInclude? ownerId,
    _i2.AuthUserInclude? receiverId,
  }) {
    _ownerId = ownerId;
    _receiverId = receiverId;
  }

  _i2.AuthUserInclude? _ownerId;

  _i2.AuthUserInclude? _receiverId;

  @override
  Map<String, _i1.Include?> get includes => {
    'ownerId': _ownerId,
    'receiverId': _receiverId,
  };

  @override
  _i1.Table<int?> get table => DeviceShare.t;
}

class DeviceShareIncludeList extends _i1.IncludeList {
  DeviceShareIncludeList._({
    _i1.WhereExpressionBuilder<DeviceShareTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DeviceShare.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => DeviceShare.t;
}

class DeviceShareRepository {
  const DeviceShareRepository._();

  final attachRow = const DeviceShareAttachRowRepository._();

  /// Returns a list of [DeviceShare]s matching the given query parameters.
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
  Future<List<DeviceShare>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<DeviceShareTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<DeviceShareTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<DeviceShareTable>? orderByList,
    _i1.Transaction? transaction,
    DeviceShareInclude? include,
  }) async {
    return session.db.find<DeviceShare>(
      where: where?.call(DeviceShare.t),
      orderBy: orderBy?.call(DeviceShare.t),
      orderByList: orderByList?.call(DeviceShare.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [DeviceShare] matching the given query parameters.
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
  Future<DeviceShare?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<DeviceShareTable>? where,
    int? offset,
    _i1.OrderByBuilder<DeviceShareTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<DeviceShareTable>? orderByList,
    _i1.Transaction? transaction,
    DeviceShareInclude? include,
  }) async {
    return session.db.findFirstRow<DeviceShare>(
      where: where?.call(DeviceShare.t),
      orderBy: orderBy?.call(DeviceShare.t),
      orderByList: orderByList?.call(DeviceShare.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [DeviceShare] by its [id] or null if no such row exists.
  Future<DeviceShare?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    DeviceShareInclude? include,
  }) async {
    return session.db.findById<DeviceShare>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [DeviceShare]s in the list and returns the inserted rows.
  ///
  /// The returned [DeviceShare]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<DeviceShare>> insert(
    _i1.Session session,
    List<DeviceShare> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<DeviceShare>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [DeviceShare] and returns the inserted row.
  ///
  /// The returned [DeviceShare] will have its `id` field set.
  Future<DeviceShare> insertRow(
    _i1.Session session,
    DeviceShare row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<DeviceShare>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [DeviceShare]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<DeviceShare>> update(
    _i1.Session session,
    List<DeviceShare> rows, {
    _i1.ColumnSelections<DeviceShareTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<DeviceShare>(
      rows,
      columns: columns?.call(DeviceShare.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DeviceShare]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DeviceShare> updateRow(
    _i1.Session session,
    DeviceShare row, {
    _i1.ColumnSelections<DeviceShareTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<DeviceShare>(
      row,
      columns: columns?.call(DeviceShare.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DeviceShare] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DeviceShare?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<DeviceShareUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<DeviceShare>(
      id,
      columnValues: columnValues(DeviceShare.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DeviceShare]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<DeviceShare>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<DeviceShareUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<DeviceShareTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<DeviceShareTable>? orderBy,
    _i1.OrderByListBuilder<DeviceShareTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<DeviceShare>(
      columnValues: columnValues(DeviceShare.t.updateTable),
      where: where(DeviceShare.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DeviceShare.t),
      orderByList: orderByList?.call(DeviceShare.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [DeviceShare]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<DeviceShare>> delete(
    _i1.Session session,
    List<DeviceShare> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<DeviceShare>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [DeviceShare].
  Future<DeviceShare> deleteRow(
    _i1.Session session,
    DeviceShare row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DeviceShare>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<DeviceShare>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<DeviceShareTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<DeviceShare>(
      where: where(DeviceShare.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<DeviceShareTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<DeviceShare>(
      where: where?.call(DeviceShare.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class DeviceShareAttachRowRepository {
  const DeviceShareAttachRowRepository._();

  /// Creates a relation between the given [DeviceShare] and [AuthUser]
  /// by setting the [DeviceShare]'s foreign key `ownerIdId` to refer to the [AuthUser].
  Future<void> ownerId(
    _i1.Session session,
    DeviceShare deviceShare,
    _i2.AuthUser ownerId, {
    _i1.Transaction? transaction,
  }) async {
    if (deviceShare.id == null) {
      throw ArgumentError.notNull('deviceShare.id');
    }
    if (ownerId.id == null) {
      throw ArgumentError.notNull('ownerId.id');
    }

    var $deviceShare = deviceShare.copyWith(ownerIdId: ownerId.id);
    await session.db.updateRow<DeviceShare>(
      $deviceShare,
      columns: [DeviceShare.t.ownerIdId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [DeviceShare] and [AuthUser]
  /// by setting the [DeviceShare]'s foreign key `receiverIdId` to refer to the [AuthUser].
  Future<void> receiverId(
    _i1.Session session,
    DeviceShare deviceShare,
    _i2.AuthUser receiverId, {
    _i1.Transaction? transaction,
  }) async {
    if (deviceShare.id == null) {
      throw ArgumentError.notNull('deviceShare.id');
    }
    if (receiverId.id == null) {
      throw ArgumentError.notNull('receiverId.id');
    }

    var $deviceShare = deviceShare.copyWith(receiverIdId: receiverId.id);
    await session.db.updateRow<DeviceShare>(
      $deviceShare,
      columns: [DeviceShare.t.receiverIdId],
      transaction: transaction,
    );
  }
}
