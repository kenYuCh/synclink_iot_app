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
import '../../models/device/device.dart' as _i2;
import '../../models/device/device_feature.dart' as _i3;
import 'package:synclinkiotapp_server/src/generated/protocol.dart' as _i4;

abstract class ActiveServicePoint
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  ActiveServicePoint._({
    this.id,
    required this.deviceId,
    this.device,
    required this.featureId,
    this.feature,
    bool? isPaid,
    double? monthlyPrice,
    this.lastValue,
    DateTime? updatedAt,
  }) : isPaid = isPaid ?? true,
       monthlyPrice = monthlyPrice ?? 5.0,
       updatedAt = updatedAt ?? DateTime.now();

  factory ActiveServicePoint({
    int? id,
    required int deviceId,
    _i2.Device? device,
    required int featureId,
    _i3.DeviceFeatureName? feature,
    bool? isPaid,
    double? monthlyPrice,
    String? lastValue,
    DateTime? updatedAt,
  }) = _ActiveServicePointImpl;

  factory ActiveServicePoint.fromJson(Map<String, dynamic> jsonSerialization) {
    return ActiveServicePoint(
      id: jsonSerialization['id'] as int?,
      deviceId: jsonSerialization['deviceId'] as int,
      device: jsonSerialization['device'] == null
          ? null
          : _i4.Protocol().deserialize<_i2.Device>(jsonSerialization['device']),
      featureId: jsonSerialization['featureId'] as int,
      feature: jsonSerialization['feature'] == null
          ? null
          : _i4.Protocol().deserialize<_i3.DeviceFeatureName>(
              jsonSerialization['feature'],
            ),
      isPaid: jsonSerialization['isPaid'] as bool?,
      monthlyPrice: (jsonSerialization['monthlyPrice'] as num?)?.toDouble(),
      lastValue: jsonSerialization['lastValue'] as String?,
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = ActiveServicePointTable();

  static const db = ActiveServicePointRepository._();

  @override
  int? id;

  int deviceId;

  _i2.Device? device;

  int featureId;

  _i3.DeviceFeatureName? feature;

  bool isPaid;

  double monthlyPrice;

  String? lastValue;

  DateTime updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [ActiveServicePoint]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ActiveServicePoint copyWith({
    int? id,
    int? deviceId,
    _i2.Device? device,
    int? featureId,
    _i3.DeviceFeatureName? feature,
    bool? isPaid,
    double? monthlyPrice,
    String? lastValue,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ActiveServicePoint',
      if (id != null) 'id': id,
      'deviceId': deviceId,
      if (device != null) 'device': device?.toJson(),
      'featureId': featureId,
      if (feature != null) 'feature': feature?.toJson(),
      'isPaid': isPaid,
      'monthlyPrice': monthlyPrice,
      if (lastValue != null) 'lastValue': lastValue,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ActiveServicePoint',
      if (id != null) 'id': id,
      'deviceId': deviceId,
      if (device != null) 'device': device?.toJsonForProtocol(),
      'featureId': featureId,
      if (feature != null) 'feature': feature?.toJsonForProtocol(),
      'isPaid': isPaid,
      'monthlyPrice': monthlyPrice,
      if (lastValue != null) 'lastValue': lastValue,
      'updatedAt': updatedAt.toJson(),
    };
  }

  static ActiveServicePointInclude include({
    _i2.DeviceInclude? device,
    _i3.DeviceFeatureNameInclude? feature,
  }) {
    return ActiveServicePointInclude._(
      device: device,
      feature: feature,
    );
  }

  static ActiveServicePointIncludeList includeList({
    _i1.WhereExpressionBuilder<ActiveServicePointTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ActiveServicePointTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ActiveServicePointTable>? orderByList,
    ActiveServicePointInclude? include,
  }) {
    return ActiveServicePointIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ActiveServicePoint.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(ActiveServicePoint.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ActiveServicePointImpl extends ActiveServicePoint {
  _ActiveServicePointImpl({
    int? id,
    required int deviceId,
    _i2.Device? device,
    required int featureId,
    _i3.DeviceFeatureName? feature,
    bool? isPaid,
    double? monthlyPrice,
    String? lastValue,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         deviceId: deviceId,
         device: device,
         featureId: featureId,
         feature: feature,
         isPaid: isPaid,
         monthlyPrice: monthlyPrice,
         lastValue: lastValue,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ActiveServicePoint]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ActiveServicePoint copyWith({
    Object? id = _Undefined,
    int? deviceId,
    Object? device = _Undefined,
    int? featureId,
    Object? feature = _Undefined,
    bool? isPaid,
    double? monthlyPrice,
    Object? lastValue = _Undefined,
    DateTime? updatedAt,
  }) {
    return ActiveServicePoint(
      id: id is int? ? id : this.id,
      deviceId: deviceId ?? this.deviceId,
      device: device is _i2.Device? ? device : this.device?.copyWith(),
      featureId: featureId ?? this.featureId,
      feature: feature is _i3.DeviceFeatureName?
          ? feature
          : this.feature?.copyWith(),
      isPaid: isPaid ?? this.isPaid,
      monthlyPrice: monthlyPrice ?? this.monthlyPrice,
      lastValue: lastValue is String? ? lastValue : this.lastValue,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ActiveServicePointUpdateTable
    extends _i1.UpdateTable<ActiveServicePointTable> {
  ActiveServicePointUpdateTable(super.table);

  _i1.ColumnValue<int, int> deviceId(int value) => _i1.ColumnValue(
    table.deviceId,
    value,
  );

  _i1.ColumnValue<int, int> featureId(int value) => _i1.ColumnValue(
    table.featureId,
    value,
  );

  _i1.ColumnValue<bool, bool> isPaid(bool value) => _i1.ColumnValue(
    table.isPaid,
    value,
  );

  _i1.ColumnValue<double, double> monthlyPrice(double value) => _i1.ColumnValue(
    table.monthlyPrice,
    value,
  );

  _i1.ColumnValue<String, String> lastValue(String? value) => _i1.ColumnValue(
    table.lastValue,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _i1.ColumnValue(
        table.updatedAt,
        value,
      );
}

class ActiveServicePointTable extends _i1.Table<int?> {
  ActiveServicePointTable({super.tableRelation})
    : super(tableName: 'active_service_point') {
    updateTable = ActiveServicePointUpdateTable(this);
    deviceId = _i1.ColumnInt(
      'deviceId',
      this,
    );
    featureId = _i1.ColumnInt(
      'featureId',
      this,
    );
    isPaid = _i1.ColumnBool(
      'isPaid',
      this,
      hasDefault: true,
    );
    monthlyPrice = _i1.ColumnDouble(
      'monthlyPrice',
      this,
      hasDefault: true,
    );
    lastValue = _i1.ColumnString(
      'lastValue',
      this,
    );
    updatedAt = _i1.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final ActiveServicePointUpdateTable updateTable;

  late final _i1.ColumnInt deviceId;

  _i2.DeviceTable? _device;

  late final _i1.ColumnInt featureId;

  _i3.DeviceFeatureNameTable? _feature;

  late final _i1.ColumnBool isPaid;

  late final _i1.ColumnDouble monthlyPrice;

  late final _i1.ColumnString lastValue;

  late final _i1.ColumnDateTime updatedAt;

  _i2.DeviceTable get device {
    if (_device != null) return _device!;
    _device = _i1.createRelationTable(
      relationFieldName: 'device',
      field: ActiveServicePoint.t.deviceId,
      foreignField: _i2.Device.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.DeviceTable(tableRelation: foreignTableRelation),
    );
    return _device!;
  }

  _i3.DeviceFeatureNameTable get feature {
    if (_feature != null) return _feature!;
    _feature = _i1.createRelationTable(
      relationFieldName: 'feature',
      field: ActiveServicePoint.t.featureId,
      foreignField: _i3.DeviceFeatureName.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i3.DeviceFeatureNameTable(tableRelation: foreignTableRelation),
    );
    return _feature!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    deviceId,
    featureId,
    isPaid,
    monthlyPrice,
    lastValue,
    updatedAt,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'device') {
      return device;
    }
    if (relationField == 'feature') {
      return feature;
    }
    return null;
  }
}

class ActiveServicePointInclude extends _i1.IncludeObject {
  ActiveServicePointInclude._({
    _i2.DeviceInclude? device,
    _i3.DeviceFeatureNameInclude? feature,
  }) {
    _device = device;
    _feature = feature;
  }

  _i2.DeviceInclude? _device;

  _i3.DeviceFeatureNameInclude? _feature;

  @override
  Map<String, _i1.Include?> get includes => {
    'device': _device,
    'feature': _feature,
  };

  @override
  _i1.Table<int?> get table => ActiveServicePoint.t;
}

class ActiveServicePointIncludeList extends _i1.IncludeList {
  ActiveServicePointIncludeList._({
    _i1.WhereExpressionBuilder<ActiveServicePointTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ActiveServicePoint.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => ActiveServicePoint.t;
}

class ActiveServicePointRepository {
  const ActiveServicePointRepository._();

  final attachRow = const ActiveServicePointAttachRowRepository._();

  /// Returns a list of [ActiveServicePoint]s matching the given query parameters.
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
  Future<List<ActiveServicePoint>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ActiveServicePointTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ActiveServicePointTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ActiveServicePointTable>? orderByList,
    _i1.Transaction? transaction,
    ActiveServicePointInclude? include,
  }) async {
    return session.db.find<ActiveServicePoint>(
      where: where?.call(ActiveServicePoint.t),
      orderBy: orderBy?.call(ActiveServicePoint.t),
      orderByList: orderByList?.call(ActiveServicePoint.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [ActiveServicePoint] matching the given query parameters.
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
  Future<ActiveServicePoint?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ActiveServicePointTable>? where,
    int? offset,
    _i1.OrderByBuilder<ActiveServicePointTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ActiveServicePointTable>? orderByList,
    _i1.Transaction? transaction,
    ActiveServicePointInclude? include,
  }) async {
    return session.db.findFirstRow<ActiveServicePoint>(
      where: where?.call(ActiveServicePoint.t),
      orderBy: orderBy?.call(ActiveServicePoint.t),
      orderByList: orderByList?.call(ActiveServicePoint.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [ActiveServicePoint] by its [id] or null if no such row exists.
  Future<ActiveServicePoint?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    ActiveServicePointInclude? include,
  }) async {
    return session.db.findById<ActiveServicePoint>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [ActiveServicePoint]s in the list and returns the inserted rows.
  ///
  /// The returned [ActiveServicePoint]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<ActiveServicePoint>> insert(
    _i1.Session session,
    List<ActiveServicePoint> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<ActiveServicePoint>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [ActiveServicePoint] and returns the inserted row.
  ///
  /// The returned [ActiveServicePoint] will have its `id` field set.
  Future<ActiveServicePoint> insertRow(
    _i1.Session session,
    ActiveServicePoint row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<ActiveServicePoint>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [ActiveServicePoint]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<ActiveServicePoint>> update(
    _i1.Session session,
    List<ActiveServicePoint> rows, {
    _i1.ColumnSelections<ActiveServicePointTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<ActiveServicePoint>(
      rows,
      columns: columns?.call(ActiveServicePoint.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ActiveServicePoint]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ActiveServicePoint> updateRow(
    _i1.Session session,
    ActiveServicePoint row, {
    _i1.ColumnSelections<ActiveServicePointTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<ActiveServicePoint>(
      row,
      columns: columns?.call(ActiveServicePoint.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ActiveServicePoint] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ActiveServicePoint?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<ActiveServicePointUpdateTable>
    columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<ActiveServicePoint>(
      id,
      columnValues: columnValues(ActiveServicePoint.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ActiveServicePoint]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<ActiveServicePoint>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<ActiveServicePointUpdateTable>
    columnValues,
    required _i1.WhereExpressionBuilder<ActiveServicePointTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ActiveServicePointTable>? orderBy,
    _i1.OrderByListBuilder<ActiveServicePointTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<ActiveServicePoint>(
      columnValues: columnValues(ActiveServicePoint.t.updateTable),
      where: where(ActiveServicePoint.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ActiveServicePoint.t),
      orderByList: orderByList?.call(ActiveServicePoint.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [ActiveServicePoint]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<ActiveServicePoint>> delete(
    _i1.Session session,
    List<ActiveServicePoint> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<ActiveServicePoint>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [ActiveServicePoint].
  Future<ActiveServicePoint> deleteRow(
    _i1.Session session,
    ActiveServicePoint row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ActiveServicePoint>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<ActiveServicePoint>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<ActiveServicePointTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<ActiveServicePoint>(
      where: where(ActiveServicePoint.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ActiveServicePointTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<ActiveServicePoint>(
      where: where?.call(ActiveServicePoint.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class ActiveServicePointAttachRowRepository {
  const ActiveServicePointAttachRowRepository._();

  /// Creates a relation between the given [ActiveServicePoint] and [Device]
  /// by setting the [ActiveServicePoint]'s foreign key `deviceId` to refer to the [Device].
  Future<void> device(
    _i1.Session session,
    ActiveServicePoint activeServicePoint,
    _i2.Device device, {
    _i1.Transaction? transaction,
  }) async {
    if (activeServicePoint.id == null) {
      throw ArgumentError.notNull('activeServicePoint.id');
    }
    if (device.id == null) {
      throw ArgumentError.notNull('device.id');
    }

    var $activeServicePoint = activeServicePoint.copyWith(deviceId: device.id);
    await session.db.updateRow<ActiveServicePoint>(
      $activeServicePoint,
      columns: [ActiveServicePoint.t.deviceId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [ActiveServicePoint] and [DeviceFeatureName]
  /// by setting the [ActiveServicePoint]'s foreign key `featureId` to refer to the [DeviceFeatureName].
  Future<void> feature(
    _i1.Session session,
    ActiveServicePoint activeServicePoint,
    _i3.DeviceFeatureName feature, {
    _i1.Transaction? transaction,
  }) async {
    if (activeServicePoint.id == null) {
      throw ArgumentError.notNull('activeServicePoint.id');
    }
    if (feature.id == null) {
      throw ArgumentError.notNull('feature.id');
    }

    var $activeServicePoint = activeServicePoint.copyWith(
      featureId: feature.id,
    );
    await session.db.updateRow<ActiveServicePoint>(
      $activeServicePoint,
      columns: [ActiveServicePoint.t.featureId],
      transaction: transaction,
    );
  }
}
