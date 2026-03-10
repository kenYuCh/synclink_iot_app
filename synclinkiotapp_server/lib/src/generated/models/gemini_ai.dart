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

/// Our AI generated
abstract class GeminiAiModel
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  GeminiAiModel._({
    this.id,
    required this.author,
    required this.authUserId,
    this.authUser,
    required this.text,
    required this.date,
    required this.ingredients,
  });

  factory GeminiAiModel({
    int? id,
    required String author,
    required _i1.UuidValue authUserId,
    _i2.AuthUser? authUser,
    required String text,
    required DateTime date,
    required String ingredients,
  }) = _GeminiAiModelImpl;

  factory GeminiAiModel.fromJson(Map<String, dynamic> jsonSerialization) {
    return GeminiAiModel(
      id: jsonSerialization['id'] as int?,
      author: jsonSerialization['author'] as String,
      authUserId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i3.Protocol().deserialize<_i2.AuthUser>(
              jsonSerialization['authUser'],
            ),
      text: jsonSerialization['text'] as String,
      date: _i1.DateTimeJsonExtension.fromJson(jsonSerialization['date']),
      ingredients: jsonSerialization['ingredients'] as String,
    );
  }

  static final t = GeminiAiModelTable();

  static const db = GeminiAiModelRepository._();

  @override
  int? id;

  /// The author of the recipe
  String author;

  _i1.UuidValue authUserId;

  _i2.AuthUser? authUser;

  /// The recipe text (answer)
  String text;

  /// The date the recipe was created
  DateTime date;

  /// The ingredients the user has passed in (ask)
  String ingredients;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [GeminiAiModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  GeminiAiModel copyWith({
    int? id,
    String? author,
    _i1.UuidValue? authUserId,
    _i2.AuthUser? authUser,
    String? text,
    DateTime? date,
    String? ingredients,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GeminiAiModel',
      if (id != null) 'id': id,
      'author': author,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'text': text,
      'date': date.toJson(),
      'ingredients': ingredients,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GeminiAiModel',
      if (id != null) 'id': id,
      'author': author,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJsonForProtocol(),
      'text': text,
      'date': date.toJson(),
      'ingredients': ingredients,
    };
  }

  static GeminiAiModelInclude include({_i2.AuthUserInclude? authUser}) {
    return GeminiAiModelInclude._(authUser: authUser);
  }

  static GeminiAiModelIncludeList includeList({
    _i1.WhereExpressionBuilder<GeminiAiModelTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<GeminiAiModelTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<GeminiAiModelTable>? orderByList,
    GeminiAiModelInclude? include,
  }) {
    return GeminiAiModelIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GeminiAiModel.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(GeminiAiModel.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GeminiAiModelImpl extends GeminiAiModel {
  _GeminiAiModelImpl({
    int? id,
    required String author,
    required _i1.UuidValue authUserId,
    _i2.AuthUser? authUser,
    required String text,
    required DateTime date,
    required String ingredients,
  }) : super._(
         id: id,
         author: author,
         authUserId: authUserId,
         authUser: authUser,
         text: text,
         date: date,
         ingredients: ingredients,
       );

  /// Returns a shallow copy of this [GeminiAiModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  GeminiAiModel copyWith({
    Object? id = _Undefined,
    String? author,
    _i1.UuidValue? authUserId,
    Object? authUser = _Undefined,
    String? text,
    DateTime? date,
    String? ingredients,
  }) {
    return GeminiAiModel(
      id: id is int? ? id : this.id,
      author: author ?? this.author,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _i2.AuthUser?
          ? authUser
          : this.authUser?.copyWith(),
      text: text ?? this.text,
      date: date ?? this.date,
      ingredients: ingredients ?? this.ingredients,
    );
  }
}

class GeminiAiModelUpdateTable extends _i1.UpdateTable<GeminiAiModelTable> {
  GeminiAiModelUpdateTable(super.table);

  _i1.ColumnValue<String, String> author(String value) => _i1.ColumnValue(
    table.author,
    value,
  );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> authUserId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.authUserId,
    value,
  );

  _i1.ColumnValue<String, String> text(String value) => _i1.ColumnValue(
    table.text,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> date(DateTime value) => _i1.ColumnValue(
    table.date,
    value,
  );

  _i1.ColumnValue<String, String> ingredients(String value) => _i1.ColumnValue(
    table.ingredients,
    value,
  );
}

class GeminiAiModelTable extends _i1.Table<int?> {
  GeminiAiModelTable({super.tableRelation})
    : super(tableName: 'gemini_ai_models') {
    updateTable = GeminiAiModelUpdateTable(this);
    author = _i1.ColumnString(
      'author',
      this,
    );
    authUserId = _i1.ColumnUuid(
      'authUserId',
      this,
    );
    text = _i1.ColumnString(
      'text',
      this,
    );
    date = _i1.ColumnDateTime(
      'date',
      this,
    );
    ingredients = _i1.ColumnString(
      'ingredients',
      this,
    );
  }

  late final GeminiAiModelUpdateTable updateTable;

  /// The author of the recipe
  late final _i1.ColumnString author;

  late final _i1.ColumnUuid authUserId;

  _i2.AuthUserTable? _authUser;

  /// The recipe text (answer)
  late final _i1.ColumnString text;

  /// The date the recipe was created
  late final _i1.ColumnDateTime date;

  /// The ingredients the user has passed in (ask)
  late final _i1.ColumnString ingredients;

  _i2.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _i1.createRelationTable(
      relationFieldName: 'authUser',
      field: GeminiAiModel.t.authUserId,
      foreignField: _i2.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _authUser!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    author,
    authUserId,
    text,
    date,
    ingredients,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'authUser') {
      return authUser;
    }
    return null;
  }
}

class GeminiAiModelInclude extends _i1.IncludeObject {
  GeminiAiModelInclude._({_i2.AuthUserInclude? authUser}) {
    _authUser = authUser;
  }

  _i2.AuthUserInclude? _authUser;

  @override
  Map<String, _i1.Include?> get includes => {'authUser': _authUser};

  @override
  _i1.Table<int?> get table => GeminiAiModel.t;
}

class GeminiAiModelIncludeList extends _i1.IncludeList {
  GeminiAiModelIncludeList._({
    _i1.WhereExpressionBuilder<GeminiAiModelTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(GeminiAiModel.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => GeminiAiModel.t;
}

class GeminiAiModelRepository {
  const GeminiAiModelRepository._();

  final attachRow = const GeminiAiModelAttachRowRepository._();

  /// Returns a list of [GeminiAiModel]s matching the given query parameters.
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
  Future<List<GeminiAiModel>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<GeminiAiModelTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<GeminiAiModelTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<GeminiAiModelTable>? orderByList,
    _i1.Transaction? transaction,
    GeminiAiModelInclude? include,
  }) async {
    return session.db.find<GeminiAiModel>(
      where: where?.call(GeminiAiModel.t),
      orderBy: orderBy?.call(GeminiAiModel.t),
      orderByList: orderByList?.call(GeminiAiModel.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [GeminiAiModel] matching the given query parameters.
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
  Future<GeminiAiModel?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<GeminiAiModelTable>? where,
    int? offset,
    _i1.OrderByBuilder<GeminiAiModelTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<GeminiAiModelTable>? orderByList,
    _i1.Transaction? transaction,
    GeminiAiModelInclude? include,
  }) async {
    return session.db.findFirstRow<GeminiAiModel>(
      where: where?.call(GeminiAiModel.t),
      orderBy: orderBy?.call(GeminiAiModel.t),
      orderByList: orderByList?.call(GeminiAiModel.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [GeminiAiModel] by its [id] or null if no such row exists.
  Future<GeminiAiModel?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    GeminiAiModelInclude? include,
  }) async {
    return session.db.findById<GeminiAiModel>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [GeminiAiModel]s in the list and returns the inserted rows.
  ///
  /// The returned [GeminiAiModel]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<GeminiAiModel>> insert(
    _i1.Session session,
    List<GeminiAiModel> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<GeminiAiModel>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [GeminiAiModel] and returns the inserted row.
  ///
  /// The returned [GeminiAiModel] will have its `id` field set.
  Future<GeminiAiModel> insertRow(
    _i1.Session session,
    GeminiAiModel row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<GeminiAiModel>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [GeminiAiModel]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<GeminiAiModel>> update(
    _i1.Session session,
    List<GeminiAiModel> rows, {
    _i1.ColumnSelections<GeminiAiModelTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<GeminiAiModel>(
      rows,
      columns: columns?.call(GeminiAiModel.t),
      transaction: transaction,
    );
  }

  /// Updates a single [GeminiAiModel]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<GeminiAiModel> updateRow(
    _i1.Session session,
    GeminiAiModel row, {
    _i1.ColumnSelections<GeminiAiModelTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<GeminiAiModel>(
      row,
      columns: columns?.call(GeminiAiModel.t),
      transaction: transaction,
    );
  }

  /// Updates a single [GeminiAiModel] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<GeminiAiModel?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<GeminiAiModelUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<GeminiAiModel>(
      id,
      columnValues: columnValues(GeminiAiModel.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [GeminiAiModel]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<GeminiAiModel>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<GeminiAiModelUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<GeminiAiModelTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<GeminiAiModelTable>? orderBy,
    _i1.OrderByListBuilder<GeminiAiModelTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<GeminiAiModel>(
      columnValues: columnValues(GeminiAiModel.t.updateTable),
      where: where(GeminiAiModel.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GeminiAiModel.t),
      orderByList: orderByList?.call(GeminiAiModel.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [GeminiAiModel]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<GeminiAiModel>> delete(
    _i1.Session session,
    List<GeminiAiModel> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<GeminiAiModel>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [GeminiAiModel].
  Future<GeminiAiModel> deleteRow(
    _i1.Session session,
    GeminiAiModel row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<GeminiAiModel>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<GeminiAiModel>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<GeminiAiModelTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<GeminiAiModel>(
      where: where(GeminiAiModel.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<GeminiAiModelTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<GeminiAiModel>(
      where: where?.call(GeminiAiModel.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class GeminiAiModelAttachRowRepository {
  const GeminiAiModelAttachRowRepository._();

  /// Creates a relation between the given [GeminiAiModel] and [AuthUser]
  /// by setting the [GeminiAiModel]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _i1.Session session,
    GeminiAiModel geminiAiModel,
    _i2.AuthUser authUser, {
    _i1.Transaction? transaction,
  }) async {
    if (geminiAiModel.id == null) {
      throw ArgumentError.notNull('geminiAiModel.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $geminiAiModel = geminiAiModel.copyWith(authUserId: authUser.id);
    await session.db.updateRow<GeminiAiModel>(
      $geminiAiModel,
      columns: [GeminiAiModel.t.authUserId],
      transaction: transaction,
    );
  }
}
