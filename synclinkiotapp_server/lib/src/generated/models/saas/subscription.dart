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
import '../../models/saas/subscription_plan.dart' as _i2;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _i3;
import 'package:synclinkiotapp_server/src/generated/protocol.dart' as _i4;

abstract class Subscription
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Subscription._({
    this.id,
    required this.planId,
    this.plan,
    required this.authUserId,
    this.authUser,
    required this.startDate,
    required this.endDate,
    required this.status,
    int? extraPointCount,
  }) : extraPointCount = extraPointCount ?? 0;

  factory Subscription({
    int? id,
    required int planId,
    _i2.SubscriptionPlan? plan,
    required _i1.UuidValue authUserId,
    _i3.AuthUser? authUser,
    required DateTime startDate,
    required DateTime endDate,
    required String status,
    int? extraPointCount,
  }) = _SubscriptionImpl;

  factory Subscription.fromJson(Map<String, dynamic> jsonSerialization) {
    return Subscription(
      id: jsonSerialization['id'] as int?,
      planId: jsonSerialization['planId'] as int,
      plan: jsonSerialization['plan'] == null
          ? null
          : _i4.Protocol().deserialize<_i2.SubscriptionPlan>(
              jsonSerialization['plan'],
            ),
      authUserId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i4.Protocol().deserialize<_i3.AuthUser>(
              jsonSerialization['authUser'],
            ),
      startDate: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['startDate'],
      ),
      endDate: _i1.DateTimeJsonExtension.fromJson(jsonSerialization['endDate']),
      status: jsonSerialization['status'] as String,
      extraPointCount: jsonSerialization['extraPointCount'] as int?,
    );
  }

  static final t = SubscriptionTable();

  static const db = SubscriptionRepository._();

  @override
  int? id;

  int planId;

  _i2.SubscriptionPlan? plan;

  _i1.UuidValue authUserId;

  _i3.AuthUser? authUser;

  DateTime startDate;

  DateTime endDate;

  String status;

  int extraPointCount;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Subscription]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Subscription copyWith({
    int? id,
    int? planId,
    _i2.SubscriptionPlan? plan,
    _i1.UuidValue? authUserId,
    _i3.AuthUser? authUser,
    DateTime? startDate,
    DateTime? endDate,
    String? status,
    int? extraPointCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Subscription',
      if (id != null) 'id': id,
      'planId': planId,
      if (plan != null) 'plan': plan?.toJson(),
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'startDate': startDate.toJson(),
      'endDate': endDate.toJson(),
      'status': status,
      'extraPointCount': extraPointCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Subscription',
      if (id != null) 'id': id,
      'planId': planId,
      if (plan != null) 'plan': plan?.toJsonForProtocol(),
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJsonForProtocol(),
      'startDate': startDate.toJson(),
      'endDate': endDate.toJson(),
      'status': status,
      'extraPointCount': extraPointCount,
    };
  }

  static SubscriptionInclude include({
    _i2.SubscriptionPlanInclude? plan,
    _i3.AuthUserInclude? authUser,
  }) {
    return SubscriptionInclude._(
      plan: plan,
      authUser: authUser,
    );
  }

  static SubscriptionIncludeList includeList({
    _i1.WhereExpressionBuilder<SubscriptionTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SubscriptionTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SubscriptionTable>? orderByList,
    SubscriptionInclude? include,
  }) {
    return SubscriptionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Subscription.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Subscription.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SubscriptionImpl extends Subscription {
  _SubscriptionImpl({
    int? id,
    required int planId,
    _i2.SubscriptionPlan? plan,
    required _i1.UuidValue authUserId,
    _i3.AuthUser? authUser,
    required DateTime startDate,
    required DateTime endDate,
    required String status,
    int? extraPointCount,
  }) : super._(
         id: id,
         planId: planId,
         plan: plan,
         authUserId: authUserId,
         authUser: authUser,
         startDate: startDate,
         endDate: endDate,
         status: status,
         extraPointCount: extraPointCount,
       );

  /// Returns a shallow copy of this [Subscription]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Subscription copyWith({
    Object? id = _Undefined,
    int? planId,
    Object? plan = _Undefined,
    _i1.UuidValue? authUserId,
    Object? authUser = _Undefined,
    DateTime? startDate,
    DateTime? endDate,
    String? status,
    int? extraPointCount,
  }) {
    return Subscription(
      id: id is int? ? id : this.id,
      planId: planId ?? this.planId,
      plan: plan is _i2.SubscriptionPlan? ? plan : this.plan?.copyWith(),
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _i3.AuthUser?
          ? authUser
          : this.authUser?.copyWith(),
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      status: status ?? this.status,
      extraPointCount: extraPointCount ?? this.extraPointCount,
    );
  }
}

class SubscriptionUpdateTable extends _i1.UpdateTable<SubscriptionTable> {
  SubscriptionUpdateTable(super.table);

  _i1.ColumnValue<int, int> planId(int value) => _i1.ColumnValue(
    table.planId,
    value,
  );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> authUserId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.authUserId,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> startDate(DateTime value) =>
      _i1.ColumnValue(
        table.startDate,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> endDate(DateTime value) =>
      _i1.ColumnValue(
        table.endDate,
        value,
      );

  _i1.ColumnValue<String, String> status(String value) => _i1.ColumnValue(
    table.status,
    value,
  );

  _i1.ColumnValue<int, int> extraPointCount(int value) => _i1.ColumnValue(
    table.extraPointCount,
    value,
  );
}

class SubscriptionTable extends _i1.Table<int?> {
  SubscriptionTable({super.tableRelation}) : super(tableName: 'subscription') {
    updateTable = SubscriptionUpdateTable(this);
    planId = _i1.ColumnInt(
      'planId',
      this,
    );
    authUserId = _i1.ColumnUuid(
      'authUserId',
      this,
    );
    startDate = _i1.ColumnDateTime(
      'startDate',
      this,
    );
    endDate = _i1.ColumnDateTime(
      'endDate',
      this,
    );
    status = _i1.ColumnString(
      'status',
      this,
    );
    extraPointCount = _i1.ColumnInt(
      'extraPointCount',
      this,
      hasDefault: true,
    );
  }

  late final SubscriptionUpdateTable updateTable;

  late final _i1.ColumnInt planId;

  _i2.SubscriptionPlanTable? _plan;

  late final _i1.ColumnUuid authUserId;

  _i3.AuthUserTable? _authUser;

  late final _i1.ColumnDateTime startDate;

  late final _i1.ColumnDateTime endDate;

  late final _i1.ColumnString status;

  late final _i1.ColumnInt extraPointCount;

  _i2.SubscriptionPlanTable get plan {
    if (_plan != null) return _plan!;
    _plan = _i1.createRelationTable(
      relationFieldName: 'plan',
      field: Subscription.t.planId,
      foreignField: _i2.SubscriptionPlan.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.SubscriptionPlanTable(tableRelation: foreignTableRelation),
    );
    return _plan!;
  }

  _i3.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _i1.createRelationTable(
      relationFieldName: 'authUser',
      field: Subscription.t.authUserId,
      foreignField: _i3.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i3.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _authUser!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    planId,
    authUserId,
    startDate,
    endDate,
    status,
    extraPointCount,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'plan') {
      return plan;
    }
    if (relationField == 'authUser') {
      return authUser;
    }
    return null;
  }
}

class SubscriptionInclude extends _i1.IncludeObject {
  SubscriptionInclude._({
    _i2.SubscriptionPlanInclude? plan,
    _i3.AuthUserInclude? authUser,
  }) {
    _plan = plan;
    _authUser = authUser;
  }

  _i2.SubscriptionPlanInclude? _plan;

  _i3.AuthUserInclude? _authUser;

  @override
  Map<String, _i1.Include?> get includes => {
    'plan': _plan,
    'authUser': _authUser,
  };

  @override
  _i1.Table<int?> get table => Subscription.t;
}

class SubscriptionIncludeList extends _i1.IncludeList {
  SubscriptionIncludeList._({
    _i1.WhereExpressionBuilder<SubscriptionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Subscription.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Subscription.t;
}

class SubscriptionRepository {
  const SubscriptionRepository._();

  final attachRow = const SubscriptionAttachRowRepository._();

  /// Returns a list of [Subscription]s matching the given query parameters.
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
  Future<List<Subscription>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SubscriptionTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SubscriptionTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SubscriptionTable>? orderByList,
    _i1.Transaction? transaction,
    SubscriptionInclude? include,
  }) async {
    return session.db.find<Subscription>(
      where: where?.call(Subscription.t),
      orderBy: orderBy?.call(Subscription.t),
      orderByList: orderByList?.call(Subscription.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [Subscription] matching the given query parameters.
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
  Future<Subscription?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SubscriptionTable>? where,
    int? offset,
    _i1.OrderByBuilder<SubscriptionTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SubscriptionTable>? orderByList,
    _i1.Transaction? transaction,
    SubscriptionInclude? include,
  }) async {
    return session.db.findFirstRow<Subscription>(
      where: where?.call(Subscription.t),
      orderBy: orderBy?.call(Subscription.t),
      orderByList: orderByList?.call(Subscription.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [Subscription] by its [id] or null if no such row exists.
  Future<Subscription?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    SubscriptionInclude? include,
  }) async {
    return session.db.findById<Subscription>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [Subscription]s in the list and returns the inserted rows.
  ///
  /// The returned [Subscription]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<Subscription>> insert(
    _i1.Session session,
    List<Subscription> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Subscription>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [Subscription] and returns the inserted row.
  ///
  /// The returned [Subscription] will have its `id` field set.
  Future<Subscription> insertRow(
    _i1.Session session,
    Subscription row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Subscription>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Subscription]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Subscription>> update(
    _i1.Session session,
    List<Subscription> rows, {
    _i1.ColumnSelections<SubscriptionTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Subscription>(
      rows,
      columns: columns?.call(Subscription.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Subscription]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Subscription> updateRow(
    _i1.Session session,
    Subscription row, {
    _i1.ColumnSelections<SubscriptionTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Subscription>(
      row,
      columns: columns?.call(Subscription.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Subscription] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Subscription?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<SubscriptionUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Subscription>(
      id,
      columnValues: columnValues(Subscription.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Subscription]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Subscription>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<SubscriptionUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<SubscriptionTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SubscriptionTable>? orderBy,
    _i1.OrderByListBuilder<SubscriptionTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Subscription>(
      columnValues: columnValues(Subscription.t.updateTable),
      where: where(Subscription.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Subscription.t),
      orderByList: orderByList?.call(Subscription.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Subscription]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Subscription>> delete(
    _i1.Session session,
    List<Subscription> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Subscription>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Subscription].
  Future<Subscription> deleteRow(
    _i1.Session session,
    Subscription row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Subscription>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Subscription>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<SubscriptionTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Subscription>(
      where: where(Subscription.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SubscriptionTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Subscription>(
      where: where?.call(Subscription.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class SubscriptionAttachRowRepository {
  const SubscriptionAttachRowRepository._();

  /// Creates a relation between the given [Subscription] and [SubscriptionPlan]
  /// by setting the [Subscription]'s foreign key `planId` to refer to the [SubscriptionPlan].
  Future<void> plan(
    _i1.Session session,
    Subscription subscription,
    _i2.SubscriptionPlan plan, {
    _i1.Transaction? transaction,
  }) async {
    if (subscription.id == null) {
      throw ArgumentError.notNull('subscription.id');
    }
    if (plan.id == null) {
      throw ArgumentError.notNull('plan.id');
    }

    var $subscription = subscription.copyWith(planId: plan.id);
    await session.db.updateRow<Subscription>(
      $subscription,
      columns: [Subscription.t.planId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [Subscription] and [AuthUser]
  /// by setting the [Subscription]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _i1.Session session,
    Subscription subscription,
    _i3.AuthUser authUser, {
    _i1.Transaction? transaction,
  }) async {
    if (subscription.id == null) {
      throw ArgumentError.notNull('subscription.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $subscription = subscription.copyWith(authUserId: authUser.id);
    await session.db.updateRow<Subscription>(
      $subscription,
      columns: [Subscription.t.authUserId],
      transaction: transaction,
    );
  }
}
