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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

abstract class LocationPing
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  LocationPing._({
    this.id,
    required this.journeyId,
    required this.lat,
    required this.lng,
    this.accuracyMeters,
    required this.recordedAt,
  });

  factory LocationPing({
    int? id,
    required int journeyId,
    required double lat,
    required double lng,
    double? accuracyMeters,
    required DateTime recordedAt,
  }) = _LocationPingImpl;

  factory LocationPing.fromJson(Map<String, dynamic> jsonSerialization) {
    return LocationPing(
      id: jsonSerialization['id'] as int?,
      journeyId: jsonSerialization['journeyId'] as int,
      lat: (jsonSerialization['lat'] as num).toDouble(),
      lng: (jsonSerialization['lng'] as num).toDouble(),
      accuracyMeters: (jsonSerialization['accuracyMeters'] as num?)?.toDouble(),
      recordedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['recordedAt'],
      ),
    );
  }

  static final t = LocationPingTable();

  static const db = LocationPingRepository._();

  @override
  int? id;

  int journeyId;

  double lat;

  double lng;

  double? accuracyMeters;

  DateTime recordedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [LocationPing]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  LocationPing copyWith({
    int? id,
    int? journeyId,
    double? lat,
    double? lng,
    double? accuracyMeters,
    DateTime? recordedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LocationPing',
      if (id != null) 'id': id,
      'journeyId': journeyId,
      'lat': lat,
      'lng': lng,
      if (accuracyMeters != null) 'accuracyMeters': accuracyMeters,
      'recordedAt': recordedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LocationPing',
      if (id != null) 'id': id,
      'journeyId': journeyId,
      'lat': lat,
      'lng': lng,
      if (accuracyMeters != null) 'accuracyMeters': accuracyMeters,
      'recordedAt': recordedAt.toJson(),
    };
  }

  static LocationPingInclude include() {
    return LocationPingInclude._();
  }

  static LocationPingIncludeList includeList({
    _is.WhereExpressionBuilder<LocationPingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LocationPingTable>? orderBy,
    _is.OrderByListBuilder<LocationPingTable>? orderByList,
    LocationPingInclude? include,
  }) {
    return LocationPingIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LocationPing.t),
      orderByList: orderByList?.call(LocationPing.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LocationPingImpl extends LocationPing {
  _LocationPingImpl({
    int? id,
    required int journeyId,
    required double lat,
    required double lng,
    double? accuracyMeters,
    required DateTime recordedAt,
  }) : super._(
         id: id,
         journeyId: journeyId,
         lat: lat,
         lng: lng,
         accuracyMeters: accuracyMeters,
         recordedAt: recordedAt,
       );

  /// Returns a shallow copy of this [LocationPing]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  LocationPing copyWith({
    Object? id = _Undefined,
    int? journeyId,
    double? lat,
    double? lng,
    Object? accuracyMeters = _Undefined,
    DateTime? recordedAt,
  }) {
    return LocationPing(
      id: id is int? ? id : this.id,
      journeyId: journeyId ?? this.journeyId,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      accuracyMeters: accuracyMeters is double?
          ? accuracyMeters
          : this.accuracyMeters,
      recordedAt: recordedAt ?? this.recordedAt,
    );
  }
}

class LocationPingUpdateTable extends _is.UpdateTable<LocationPingTable> {
  LocationPingUpdateTable(super.table);

  _is.ColumnValue<int, int> journeyId(int value) => _is.ColumnValue(
    table.journeyId,
    value,
  );

  _is.ColumnValue<double, double> lat(double value) => _is.ColumnValue(
    table.lat,
    value,
  );

  _is.ColumnValue<double, double> lng(double value) => _is.ColumnValue(
    table.lng,
    value,
  );

  _is.ColumnValue<double, double> accuracyMeters(double? value) =>
      _is.ColumnValue(
        table.accuracyMeters,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> recordedAt(DateTime value) =>
      _is.ColumnValue(
        table.recordedAt,
        value,
      );
}

class LocationPingTable extends _is.Table<int?> {
  LocationPingTable({super.tableRelation}) : super(tableName: 'location_ping') {
    updateTable = LocationPingUpdateTable(this);
    journeyId = _is.ColumnInt(
      'journeyId',
      this,
    );
    lat = _is.ColumnDouble(
      'lat',
      this,
    );
    lng = _is.ColumnDouble(
      'lng',
      this,
    );
    accuracyMeters = _is.ColumnDouble(
      'accuracyMeters',
      this,
    );
    recordedAt = _is.ColumnDateTime(
      'recordedAt',
      this,
    );
  }

  late final LocationPingUpdateTable updateTable;

  late final _is.ColumnInt journeyId;

  late final _is.ColumnDouble lat;

  late final _is.ColumnDouble lng;

  late final _is.ColumnDouble accuracyMeters;

  late final _is.ColumnDateTime recordedAt;

  @override
  List<_is.Column> get columns => [
    id,
    journeyId,
    lat,
    lng,
    accuracyMeters,
    recordedAt,
  ];
}

class LocationPingInclude extends _is.IncludeObject {
  LocationPingInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => LocationPing.t;
}

class LocationPingIncludeList extends _is.IncludeList {
  LocationPingIncludeList._({
    _is.WhereExpressionBuilder<LocationPingTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(LocationPing.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => LocationPing.t;
}

class LocationPingRepository {
  const LocationPingRepository._();

  /// Returns a list of [LocationPing]s matching the given query parameters.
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
  Future<List<LocationPing>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LocationPingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LocationPingTable>? orderBy,
    _is.OrderByListBuilder<LocationPingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<LocationPing>(
      where: where?.call(LocationPing.t),
      orderBy: orderBy?.call(LocationPing.t),
      orderByList: orderByList?.call(LocationPing.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [LocationPing]s matching the given query parameters every time the
  /// source tables are modified.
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
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `LocationPing.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<LocationPing>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LocationPingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LocationPingTable>? orderBy,
    _is.OrderByListBuilder<LocationPingTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<LocationPing>(
      where: where?.call(LocationPing.t),
      orderBy: orderBy?.call(LocationPing.t),
      orderByList: orderByList?.call(LocationPing.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [LocationPing] matching the given query parameters.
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
  Future<LocationPing?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LocationPingTable>? where,
    int? offset,
    _is.OrderByBuilder<LocationPingTable>? orderBy,
    _is.OrderByListBuilder<LocationPingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<LocationPing>(
      where: where?.call(LocationPing.t),
      orderBy: orderBy?.call(LocationPing.t),
      orderByList: orderByList?.call(LocationPing.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [LocationPing] by its [id] or null if no such row exists.
  Future<LocationPing?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<LocationPing>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [LocationPing]s in the list and returns the inserted rows.
  ///
  /// The returned [LocationPing]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LocationPing>> insert(
    _is.DatabaseSession session,
    List<LocationPing> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<LocationPing>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [LocationPing] and returns the inserted row.
  ///
  /// The returned [LocationPing] will have its `id` field set.
  Future<LocationPing> insertRow(
    _is.DatabaseSession session,
    LocationPing row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<LocationPing>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [LocationPing]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [LocationPing]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LocationPing>> upsert(
    _is.DatabaseSession session,
    List<LocationPing> rows, {
    required _is.ColumnSelections<LocationPingTable> conflictColumns,
    _is.ColumnSelections<LocationPingTable>? updateColumns,
    _is.WhereExpressionBuilder<LocationPingTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<LocationPing>(
      rows,
      conflictColumns: conflictColumns(LocationPing.t),
      updateColumns: updateColumns?.call(LocationPing.t),
      updateWhere: updateWhere?.call(LocationPing.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [LocationPing] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [LocationPing] will have its `id` field set.
  Future<LocationPing?> upsertRow(
    _is.DatabaseSession session,
    LocationPing row, {
    required _is.ColumnSelections<LocationPingTable> conflictColumns,
    _is.ColumnSelections<LocationPingTable>? updateColumns,
    _is.WhereExpressionBuilder<LocationPingTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<LocationPing>(
      row,
      conflictColumns: conflictColumns(LocationPing.t),
      updateColumns: updateColumns?.call(LocationPing.t),
      updateWhere: updateWhere?.call(LocationPing.t),
      transaction: transaction,
    );
  }

  /// Updates all [LocationPing]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LocationPing>> update(
    _is.DatabaseSession session,
    List<LocationPing> rows, {
    _is.ColumnSelections<LocationPingTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<LocationPing>(
      rows,
      columns: columns?.call(LocationPing.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [LocationPing]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<LocationPing> updateRow(
    _is.DatabaseSession session,
    LocationPing row, {
    _is.ColumnSelections<LocationPingTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<LocationPing>(
      row,
      columns: columns?.call(LocationPing.t),
      transaction: transaction,
    );
  }

  /// Updates a single [LocationPing] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<LocationPing?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<LocationPingUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<LocationPing>(
      id,
      columnValues: columnValues(LocationPing.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [LocationPing]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LocationPing>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<LocationPingUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<LocationPingTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LocationPingTable>? orderBy,
    _is.OrderByListBuilder<LocationPingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<LocationPing>(
      columnValues: columnValues(LocationPing.t.updateTable),
      where: where(LocationPing.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LocationPing.t),
      orderByList: orderByList?.call(LocationPing.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [LocationPing]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LocationPing>> delete(
    _is.DatabaseSession session,
    List<LocationPing> rows, {
    _is.OrderByBuilder<LocationPingTable>? orderBy,
    _is.OrderByListBuilder<LocationPingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<LocationPing>(
      rows,
      orderBy: orderBy?.call(LocationPing.t),
      orderByList: orderByList?.call(LocationPing.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [LocationPing].
  Future<LocationPing> deleteRow(
    _is.DatabaseSession session,
    LocationPing row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<LocationPing>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LocationPing>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LocationPingTable> where,
    _is.OrderByBuilder<LocationPingTable>? orderBy,
    _is.OrderByListBuilder<LocationPingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<LocationPing>(
      where: where(LocationPing.t),
      orderBy: orderBy?.call(LocationPing.t),
      orderByList: orderByList?.call(LocationPing.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LocationPingTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<LocationPing>(
      where: where?.call(LocationPing.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [LocationPing] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LocationPingTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<LocationPing>(
      where: where(LocationPing.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
