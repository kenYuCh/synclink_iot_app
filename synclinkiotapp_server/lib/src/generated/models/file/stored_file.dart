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

abstract class StoredFile
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  StoredFile._({
    this.id,
    required this.filename,
    required this.contentType,
    required this.storagePath,
    required this.sizeBytes,
    required this.uploadedById,
    this.uploadedBy,
    this.roomId,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory StoredFile({
    int? id,
    required String filename,
    required String contentType,
    required String storagePath,
    required int sizeBytes,
    required _i1.UuidValue uploadedById,
    _i2.AuthUser? uploadedBy,
    int? roomId,
    DateTime? createdAt,
  }) = _StoredFileImpl;

  factory StoredFile.fromJson(Map<String, dynamic> jsonSerialization) {
    return StoredFile(
      id: jsonSerialization['id'] as int?,
      filename: jsonSerialization['filename'] as String,
      contentType: jsonSerialization['contentType'] as String,
      storagePath: jsonSerialization['storagePath'] as String,
      sizeBytes: jsonSerialization['sizeBytes'] as int,
      uploadedById: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['uploadedById'],
      ),
      uploadedBy: jsonSerialization['uploadedBy'] == null
          ? null
          : _i3.Protocol().deserialize<_i2.AuthUser>(
              jsonSerialization['uploadedBy'],
            ),
      roomId: jsonSerialization['roomId'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = StoredFileTable();

  static const db = StoredFileRepository._();

  @override
  int? id;

  String filename;

  String contentType;

  String storagePath;

  int sizeBytes;

  _i1.UuidValue uploadedById;

  _i2.AuthUser? uploadedBy;

  int? roomId;

  DateTime createdAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [StoredFile]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  StoredFile copyWith({
    int? id,
    String? filename,
    String? contentType,
    String? storagePath,
    int? sizeBytes,
    _i1.UuidValue? uploadedById,
    _i2.AuthUser? uploadedBy,
    int? roomId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StoredFile',
      if (id != null) 'id': id,
      'filename': filename,
      'contentType': contentType,
      'storagePath': storagePath,
      'sizeBytes': sizeBytes,
      'uploadedById': uploadedById.toJson(),
      if (uploadedBy != null) 'uploadedBy': uploadedBy?.toJson(),
      if (roomId != null) 'roomId': roomId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StoredFile',
      if (id != null) 'id': id,
      'filename': filename,
      'contentType': contentType,
      'storagePath': storagePath,
      'sizeBytes': sizeBytes,
      'uploadedById': uploadedById.toJson(),
      if (uploadedBy != null) 'uploadedBy': uploadedBy?.toJsonForProtocol(),
      if (roomId != null) 'roomId': roomId,
      'createdAt': createdAt.toJson(),
    };
  }

  static StoredFileInclude include({_i2.AuthUserInclude? uploadedBy}) {
    return StoredFileInclude._(uploadedBy: uploadedBy);
  }

  static StoredFileIncludeList includeList({
    _i1.WhereExpressionBuilder<StoredFileTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StoredFileTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StoredFileTable>? orderByList,
    StoredFileInclude? include,
  }) {
    return StoredFileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StoredFile.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(StoredFile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StoredFileImpl extends StoredFile {
  _StoredFileImpl({
    int? id,
    required String filename,
    required String contentType,
    required String storagePath,
    required int sizeBytes,
    required _i1.UuidValue uploadedById,
    _i2.AuthUser? uploadedBy,
    int? roomId,
    DateTime? createdAt,
  }) : super._(
         id: id,
         filename: filename,
         contentType: contentType,
         storagePath: storagePath,
         sizeBytes: sizeBytes,
         uploadedById: uploadedById,
         uploadedBy: uploadedBy,
         roomId: roomId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [StoredFile]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  StoredFile copyWith({
    Object? id = _Undefined,
    String? filename,
    String? contentType,
    String? storagePath,
    int? sizeBytes,
    _i1.UuidValue? uploadedById,
    Object? uploadedBy = _Undefined,
    Object? roomId = _Undefined,
    DateTime? createdAt,
  }) {
    return StoredFile(
      id: id is int? ? id : this.id,
      filename: filename ?? this.filename,
      contentType: contentType ?? this.contentType,
      storagePath: storagePath ?? this.storagePath,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      uploadedById: uploadedById ?? this.uploadedById,
      uploadedBy: uploadedBy is _i2.AuthUser?
          ? uploadedBy
          : this.uploadedBy?.copyWith(),
      roomId: roomId is int? ? roomId : this.roomId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class StoredFileUpdateTable extends _i1.UpdateTable<StoredFileTable> {
  StoredFileUpdateTable(super.table);

  _i1.ColumnValue<String, String> filename(String value) => _i1.ColumnValue(
    table.filename,
    value,
  );

  _i1.ColumnValue<String, String> contentType(String value) => _i1.ColumnValue(
    table.contentType,
    value,
  );

  _i1.ColumnValue<String, String> storagePath(String value) => _i1.ColumnValue(
    table.storagePath,
    value,
  );

  _i1.ColumnValue<int, int> sizeBytes(int value) => _i1.ColumnValue(
    table.sizeBytes,
    value,
  );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> uploadedById(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.uploadedById,
    value,
  );

  _i1.ColumnValue<int, int> roomId(int? value) => _i1.ColumnValue(
    table.roomId,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );
}

class StoredFileTable extends _i1.Table<int?> {
  StoredFileTable({super.tableRelation}) : super(tableName: 'stored_file') {
    updateTable = StoredFileUpdateTable(this);
    filename = _i1.ColumnString(
      'filename',
      this,
    );
    contentType = _i1.ColumnString(
      'contentType',
      this,
    );
    storagePath = _i1.ColumnString(
      'storagePath',
      this,
    );
    sizeBytes = _i1.ColumnInt(
      'sizeBytes',
      this,
    );
    uploadedById = _i1.ColumnUuid(
      'uploadedById',
      this,
    );
    roomId = _i1.ColumnInt(
      'roomId',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final StoredFileUpdateTable updateTable;

  late final _i1.ColumnString filename;

  late final _i1.ColumnString contentType;

  late final _i1.ColumnString storagePath;

  late final _i1.ColumnInt sizeBytes;

  late final _i1.ColumnUuid uploadedById;

  _i2.AuthUserTable? _uploadedBy;

  late final _i1.ColumnInt roomId;

  late final _i1.ColumnDateTime createdAt;

  _i2.AuthUserTable get uploadedBy {
    if (_uploadedBy != null) return _uploadedBy!;
    _uploadedBy = _i1.createRelationTable(
      relationFieldName: 'uploadedBy',
      field: StoredFile.t.uploadedById,
      foreignField: _i2.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _uploadedBy!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    filename,
    contentType,
    storagePath,
    sizeBytes,
    uploadedById,
    roomId,
    createdAt,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'uploadedBy') {
      return uploadedBy;
    }
    return null;
  }
}

class StoredFileInclude extends _i1.IncludeObject {
  StoredFileInclude._({_i2.AuthUserInclude? uploadedBy}) {
    _uploadedBy = uploadedBy;
  }

  _i2.AuthUserInclude? _uploadedBy;

  @override
  Map<String, _i1.Include?> get includes => {'uploadedBy': _uploadedBy};

  @override
  _i1.Table<int?> get table => StoredFile.t;
}

class StoredFileIncludeList extends _i1.IncludeList {
  StoredFileIncludeList._({
    _i1.WhereExpressionBuilder<StoredFileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(StoredFile.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => StoredFile.t;
}

class StoredFileRepository {
  const StoredFileRepository._();

  final attachRow = const StoredFileAttachRowRepository._();

  /// Returns a list of [StoredFile]s matching the given query parameters.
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
  Future<List<StoredFile>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<StoredFileTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StoredFileTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StoredFileTable>? orderByList,
    _i1.Transaction? transaction,
    StoredFileInclude? include,
  }) async {
    return session.db.find<StoredFile>(
      where: where?.call(StoredFile.t),
      orderBy: orderBy?.call(StoredFile.t),
      orderByList: orderByList?.call(StoredFile.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [StoredFile] matching the given query parameters.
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
  Future<StoredFile?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<StoredFileTable>? where,
    int? offset,
    _i1.OrderByBuilder<StoredFileTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StoredFileTable>? orderByList,
    _i1.Transaction? transaction,
    StoredFileInclude? include,
  }) async {
    return session.db.findFirstRow<StoredFile>(
      where: where?.call(StoredFile.t),
      orderBy: orderBy?.call(StoredFile.t),
      orderByList: orderByList?.call(StoredFile.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [StoredFile] by its [id] or null if no such row exists.
  Future<StoredFile?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    StoredFileInclude? include,
  }) async {
    return session.db.findById<StoredFile>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [StoredFile]s in the list and returns the inserted rows.
  ///
  /// The returned [StoredFile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<StoredFile>> insert(
    _i1.Session session,
    List<StoredFile> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<StoredFile>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [StoredFile] and returns the inserted row.
  ///
  /// The returned [StoredFile] will have its `id` field set.
  Future<StoredFile> insertRow(
    _i1.Session session,
    StoredFile row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<StoredFile>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [StoredFile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<StoredFile>> update(
    _i1.Session session,
    List<StoredFile> rows, {
    _i1.ColumnSelections<StoredFileTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<StoredFile>(
      rows,
      columns: columns?.call(StoredFile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StoredFile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<StoredFile> updateRow(
    _i1.Session session,
    StoredFile row, {
    _i1.ColumnSelections<StoredFileTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<StoredFile>(
      row,
      columns: columns?.call(StoredFile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StoredFile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<StoredFile?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<StoredFileUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<StoredFile>(
      id,
      columnValues: columnValues(StoredFile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [StoredFile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<StoredFile>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<StoredFileUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<StoredFileTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StoredFileTable>? orderBy,
    _i1.OrderByListBuilder<StoredFileTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<StoredFile>(
      columnValues: columnValues(StoredFile.t.updateTable),
      where: where(StoredFile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StoredFile.t),
      orderByList: orderByList?.call(StoredFile.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [StoredFile]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<StoredFile>> delete(
    _i1.Session session,
    List<StoredFile> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<StoredFile>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [StoredFile].
  Future<StoredFile> deleteRow(
    _i1.Session session,
    StoredFile row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<StoredFile>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<StoredFile>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<StoredFileTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<StoredFile>(
      where: where(StoredFile.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<StoredFileTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<StoredFile>(
      where: where?.call(StoredFile.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class StoredFileAttachRowRepository {
  const StoredFileAttachRowRepository._();

  /// Creates a relation between the given [StoredFile] and [AuthUser]
  /// by setting the [StoredFile]'s foreign key `uploadedById` to refer to the [AuthUser].
  Future<void> uploadedBy(
    _i1.Session session,
    StoredFile storedFile,
    _i2.AuthUser uploadedBy, {
    _i1.Transaction? transaction,
  }) async {
    if (storedFile.id == null) {
      throw ArgumentError.notNull('storedFile.id');
    }
    if (uploadedBy.id == null) {
      throw ArgumentError.notNull('uploadedBy.id');
    }

    var $storedFile = storedFile.copyWith(uploadedById: uploadedBy.id);
    await session.db.updateRow<StoredFile>(
      $storedFile,
      columns: [StoredFile.t.uploadedById],
      transaction: transaction,
    );
  }
}
