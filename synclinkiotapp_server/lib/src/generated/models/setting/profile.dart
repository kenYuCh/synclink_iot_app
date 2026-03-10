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

abstract class ProfileModel
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  ProfileModel._({
    this.id,
    required this.account,
    required this.address,
    required this.phone,
    required this.authUserId,
    this.authUser,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory ProfileModel({
    int? id,
    required String account,
    required String address,
    required String phone,
    required _i1.UuidValue authUserId,
    _i2.AuthUser? authUser,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ProfileModelImpl;

  factory ProfileModel.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProfileModel(
      id: jsonSerialization['id'] as int?,
      account: jsonSerialization['account'] as String,
      address: jsonSerialization['address'] as String,
      phone: jsonSerialization['phone'] as String,
      authUserId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i3.Protocol().deserialize<_i2.AuthUser>(
              jsonSerialization['authUser'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = ProfileModelTable();

  static const db = ProfileModelRepository._();

  @override
  int? id;

  String account;

  String address;

  String phone;

  _i1.UuidValue authUserId;

  _i2.AuthUser? authUser;

  DateTime? createdAt;

  DateTime? updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [ProfileModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ProfileModel copyWith({
    int? id,
    String? account,
    String? address,
    String? phone,
    _i1.UuidValue? authUserId,
    _i2.AuthUser? authUser,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProfileModel',
      if (id != null) 'id': id,
      'account': account,
      'address': address,
      'phone': phone,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      if (createdAt != null) 'createdAt': createdAt?.toJson(),
      if (updatedAt != null) 'updatedAt': updatedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProfileModel',
      if (id != null) 'id': id,
      'account': account,
      'address': address,
      'phone': phone,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJsonForProtocol(),
      if (createdAt != null) 'createdAt': createdAt?.toJson(),
      if (updatedAt != null) 'updatedAt': updatedAt?.toJson(),
    };
  }

  static ProfileModelInclude include({_i2.AuthUserInclude? authUser}) {
    return ProfileModelInclude._(authUser: authUser);
  }

  static ProfileModelIncludeList includeList({
    _i1.WhereExpressionBuilder<ProfileModelTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ProfileModelTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ProfileModelTable>? orderByList,
    ProfileModelInclude? include,
  }) {
    return ProfileModelIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProfileModel.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(ProfileModel.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProfileModelImpl extends ProfileModel {
  _ProfileModelImpl({
    int? id,
    required String account,
    required String address,
    required String phone,
    required _i1.UuidValue authUserId,
    _i2.AuthUser? authUser,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         account: account,
         address: address,
         phone: phone,
         authUserId: authUserId,
         authUser: authUser,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ProfileModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ProfileModel copyWith({
    Object? id = _Undefined,
    String? account,
    String? address,
    String? phone,
    _i1.UuidValue? authUserId,
    Object? authUser = _Undefined,
    Object? createdAt = _Undefined,
    Object? updatedAt = _Undefined,
  }) {
    return ProfileModel(
      id: id is int? ? id : this.id,
      account: account ?? this.account,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _i2.AuthUser?
          ? authUser
          : this.authUser?.copyWith(),
      createdAt: createdAt is DateTime? ? createdAt : this.createdAt,
      updatedAt: updatedAt is DateTime? ? updatedAt : this.updatedAt,
    );
  }
}

class ProfileModelUpdateTable extends _i1.UpdateTable<ProfileModelTable> {
  ProfileModelUpdateTable(super.table);

  _i1.ColumnValue<String, String> account(String value) => _i1.ColumnValue(
    table.account,
    value,
  );

  _i1.ColumnValue<String, String> address(String value) => _i1.ColumnValue(
    table.address,
    value,
  );

  _i1.ColumnValue<String, String> phone(String value) => _i1.ColumnValue(
    table.phone,
    value,
  );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> authUserId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.authUserId,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime? value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> updatedAt(DateTime? value) =>
      _i1.ColumnValue(
        table.updatedAt,
        value,
      );
}

class ProfileModelTable extends _i1.Table<int?> {
  ProfileModelTable({super.tableRelation})
    : super(tableName: 'my_profile_model') {
    updateTable = ProfileModelUpdateTable(this);
    account = _i1.ColumnString(
      'account',
      this,
    );
    address = _i1.ColumnString(
      'address',
      this,
    );
    phone = _i1.ColumnString(
      'phone',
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

  late final ProfileModelUpdateTable updateTable;

  late final _i1.ColumnString account;

  late final _i1.ColumnString address;

  late final _i1.ColumnString phone;

  late final _i1.ColumnUuid authUserId;

  _i2.AuthUserTable? _authUser;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  _i2.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _i1.createRelationTable(
      relationFieldName: 'authUser',
      field: ProfileModel.t.authUserId,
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
    account,
    address,
    phone,
    authUserId,
    createdAt,
    updatedAt,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'authUser') {
      return authUser;
    }
    return null;
  }
}

class ProfileModelInclude extends _i1.IncludeObject {
  ProfileModelInclude._({_i2.AuthUserInclude? authUser}) {
    _authUser = authUser;
  }

  _i2.AuthUserInclude? _authUser;

  @override
  Map<String, _i1.Include?> get includes => {'authUser': _authUser};

  @override
  _i1.Table<int?> get table => ProfileModel.t;
}

class ProfileModelIncludeList extends _i1.IncludeList {
  ProfileModelIncludeList._({
    _i1.WhereExpressionBuilder<ProfileModelTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ProfileModel.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => ProfileModel.t;
}

class ProfileModelRepository {
  const ProfileModelRepository._();

  final attachRow = const ProfileModelAttachRowRepository._();

  /// Returns a list of [ProfileModel]s matching the given query parameters.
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
  Future<List<ProfileModel>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ProfileModelTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ProfileModelTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ProfileModelTable>? orderByList,
    _i1.Transaction? transaction,
    ProfileModelInclude? include,
  }) async {
    return session.db.find<ProfileModel>(
      where: where?.call(ProfileModel.t),
      orderBy: orderBy?.call(ProfileModel.t),
      orderByList: orderByList?.call(ProfileModel.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [ProfileModel] matching the given query parameters.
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
  Future<ProfileModel?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ProfileModelTable>? where,
    int? offset,
    _i1.OrderByBuilder<ProfileModelTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ProfileModelTable>? orderByList,
    _i1.Transaction? transaction,
    ProfileModelInclude? include,
  }) async {
    return session.db.findFirstRow<ProfileModel>(
      where: where?.call(ProfileModel.t),
      orderBy: orderBy?.call(ProfileModel.t),
      orderByList: orderByList?.call(ProfileModel.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [ProfileModel] by its [id] or null if no such row exists.
  Future<ProfileModel?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    ProfileModelInclude? include,
  }) async {
    return session.db.findById<ProfileModel>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [ProfileModel]s in the list and returns the inserted rows.
  ///
  /// The returned [ProfileModel]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<ProfileModel>> insert(
    _i1.Session session,
    List<ProfileModel> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<ProfileModel>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [ProfileModel] and returns the inserted row.
  ///
  /// The returned [ProfileModel] will have its `id` field set.
  Future<ProfileModel> insertRow(
    _i1.Session session,
    ProfileModel row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<ProfileModel>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [ProfileModel]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<ProfileModel>> update(
    _i1.Session session,
    List<ProfileModel> rows, {
    _i1.ColumnSelections<ProfileModelTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<ProfileModel>(
      rows,
      columns: columns?.call(ProfileModel.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ProfileModel]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ProfileModel> updateRow(
    _i1.Session session,
    ProfileModel row, {
    _i1.ColumnSelections<ProfileModelTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<ProfileModel>(
      row,
      columns: columns?.call(ProfileModel.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ProfileModel] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ProfileModel?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<ProfileModelUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<ProfileModel>(
      id,
      columnValues: columnValues(ProfileModel.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ProfileModel]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<ProfileModel>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<ProfileModelUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<ProfileModelTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ProfileModelTable>? orderBy,
    _i1.OrderByListBuilder<ProfileModelTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<ProfileModel>(
      columnValues: columnValues(ProfileModel.t.updateTable),
      where: where(ProfileModel.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProfileModel.t),
      orderByList: orderByList?.call(ProfileModel.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [ProfileModel]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<ProfileModel>> delete(
    _i1.Session session,
    List<ProfileModel> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<ProfileModel>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [ProfileModel].
  Future<ProfileModel> deleteRow(
    _i1.Session session,
    ProfileModel row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ProfileModel>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<ProfileModel>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<ProfileModelTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<ProfileModel>(
      where: where(ProfileModel.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ProfileModelTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<ProfileModel>(
      where: where?.call(ProfileModel.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class ProfileModelAttachRowRepository {
  const ProfileModelAttachRowRepository._();

  /// Creates a relation between the given [ProfileModel] and [AuthUser]
  /// by setting the [ProfileModel]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _i1.Session session,
    ProfileModel profileModel,
    _i2.AuthUser authUser, {
    _i1.Transaction? transaction,
  }) async {
    if (profileModel.id == null) {
      throw ArgumentError.notNull('profileModel.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $profileModel = profileModel.copyWith(authUserId: authUser.id);
    await session.db.updateRow<ProfileModel>(
      $profileModel,
      columns: [ProfileModel.t.authUserId],
      transaction: transaction,
    );
  }
}
