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

abstract class CheckIn
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CheckIn._({
    this.id,
    required this.journeyId,
    required this.deadlineAt,
    this.confirmedAt,
    required this.status,
  });

  factory CheckIn({
    int? id,
    required int journeyId,
    required DateTime deadlineAt,
    DateTime? confirmedAt,
    required String status,
  }) = _CheckInImpl;

  factory CheckIn.fromJson(Map<String, dynamic> jsonSerialization) {
    return CheckIn(
      id: jsonSerialization['id'] as int?,
      journeyId: jsonSerialization['journeyId'] as int,
      deadlineAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['deadlineAt'],
      ),
      confirmedAt: jsonSerialization['confirmedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['confirmedAt'],
            ),
      status: jsonSerialization['status'] as String,
    );
  }

  static final t = CheckInTable();

  static const db = CheckInRepository._();

  @override
  int? id;

  int journeyId;

  DateTime deadlineAt;

  DateTime? confirmedAt;

  String status;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CheckIn]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CheckIn copyWith({
    int? id,
    int? journeyId,
    DateTime? deadlineAt,
    DateTime? confirmedAt = const _is.$UndefinedDateTime(),
    String? status,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CheckIn',
      if (id != null) 'id': id,
      'journeyId': journeyId,
      'deadlineAt': deadlineAt.toJson(),
      if (confirmedAt != null) 'confirmedAt': confirmedAt?.toJson(),
      'status': status,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CheckIn',
      if (id != null) 'id': id,
      'journeyId': journeyId,
      'deadlineAt': deadlineAt.toJson(),
      if (confirmedAt != null) 'confirmedAt': confirmedAt?.toJson(),
      'status': status,
    };
  }

  static CheckInInclude include() {
    return CheckInInclude._();
  }

  static CheckInIncludeList includeList({
    _is.WhereExpressionBuilder<CheckInTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CheckInTable>? orderBy,
    _is.OrderByListBuilder<CheckInTable>? orderByList,
    CheckInInclude? include,
  }) {
    return CheckInIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CheckIn.t),
      orderByList: orderByList?.call(CheckIn.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CheckInImpl extends CheckIn {
  _CheckInImpl({
    int? id,
    required int journeyId,
    required DateTime deadlineAt,
    DateTime? confirmedAt,
    required String status,
  }) : super._(
         id: id,
         journeyId: journeyId,
         deadlineAt: deadlineAt,
         confirmedAt: confirmedAt,
         status: status,
       );

  /// Returns a shallow copy of this [CheckIn]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CheckIn copyWith({
    Object? id = _Undefined,
    int? journeyId,
    DateTime? deadlineAt,
    DateTime? confirmedAt = const _is.$UndefinedDateTime(),
    String? status,
  }) {
    return CheckIn(
      id: id is int? ? id : this.id,
      journeyId: journeyId ?? this.journeyId,
      deadlineAt: deadlineAt ?? this.deadlineAt,
      confirmedAt: confirmedAt is _is.UndefinedSentinel
          ? this.confirmedAt
          : confirmedAt,
      status: status ?? this.status,
    );
  }
}

class CheckInUpdateTable extends _is.UpdateTable<CheckInTable> {
  CheckInUpdateTable(super.table);

  _is.ColumnValue<int, int> journeyId(int value) => _is.ColumnValue(
    table.journeyId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> deadlineAt(DateTime value) =>
      _is.ColumnValue(
        table.deadlineAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> confirmedAt(DateTime? value) =>
      _is.ColumnValue(
        table.confirmedAt,
        value,
      );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );
}

class CheckInTable extends _is.Table<int?> {
  CheckInTable({super.tableRelation}) : super(tableName: 'check_in') {
    updateTable = CheckInUpdateTable(this);
    journeyId = _is.ColumnInt(
      'journeyId',
      this,
    );
    deadlineAt = _is.ColumnDateTime(
      'deadlineAt',
      this,
    );
    confirmedAt = _is.ColumnDateTime(
      'confirmedAt',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
  }

  late final CheckInUpdateTable updateTable;

  late final _is.ColumnInt journeyId;

  late final _is.ColumnDateTime deadlineAt;

  late final _is.ColumnDateTime confirmedAt;

  late final _is.ColumnString status;

  @override
  List<_is.Column> get columns => [
    id,
    journeyId,
    deadlineAt,
    confirmedAt,
    status,
  ];
}

class CheckInInclude extends _is.IncludeObject {
  CheckInInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CheckIn.t;
}

class CheckInIncludeList extends _is.IncludeList {
  CheckInIncludeList._({
    _is.WhereExpressionBuilder<CheckInTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CheckIn.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CheckIn.t;
}

class CheckInRepository {
  const CheckInRepository._();

  /// Returns a list of [CheckIn]s matching the given query parameters.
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
  Future<List<CheckIn>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CheckInTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CheckInTable>? orderBy,
    _is.OrderByListBuilder<CheckInTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CheckIn>(
      where: where?.call(CheckIn.t),
      orderBy: orderBy?.call(CheckIn.t),
      orderByList: orderByList?.call(CheckIn.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CheckIn]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CheckIn.t`.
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
  _ida.Stream<List<CheckIn>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CheckInTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CheckInTable>? orderBy,
    _is.OrderByListBuilder<CheckInTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CheckIn>(
      where: where?.call(CheckIn.t),
      orderBy: orderBy?.call(CheckIn.t),
      orderByList: orderByList?.call(CheckIn.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CheckIn] matching the given query parameters.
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
  Future<CheckIn?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CheckInTable>? where,
    int? offset,
    _is.OrderByBuilder<CheckInTable>? orderBy,
    _is.OrderByListBuilder<CheckInTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CheckIn>(
      where: where?.call(CheckIn.t),
      orderBy: orderBy?.call(CheckIn.t),
      orderByList: orderByList?.call(CheckIn.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CheckIn] by its [id] or null if no such row exists.
  Future<CheckIn?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CheckIn>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CheckIn]s in the list and returns the inserted rows.
  ///
  /// The returned [CheckIn]s will have their `id` fields set.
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
  Future<List<CheckIn>> insert(
    _is.DatabaseSession session,
    List<CheckIn> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CheckIn>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CheckIn] and returns the inserted row.
  ///
  /// The returned [CheckIn] will have its `id` field set.
  Future<CheckIn> insertRow(
    _is.DatabaseSession session,
    CheckIn row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CheckIn>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CheckIn]s in the list and returns the resulting rows.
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
  /// The returned [CheckIn]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CheckIn>> upsert(
    _is.DatabaseSession session,
    List<CheckIn> rows, {
    required _is.ColumnSelections<CheckInTable> conflictColumns,
    _is.ColumnSelections<CheckInTable>? updateColumns,
    _is.WhereExpressionBuilder<CheckInTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CheckIn>(
      rows,
      conflictColumns: conflictColumns(CheckIn.t),
      updateColumns: updateColumns?.call(CheckIn.t),
      updateWhere: updateWhere?.call(CheckIn.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CheckIn] and returns the resulting row.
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
  /// The returned [CheckIn] will have its `id` field set.
  Future<CheckIn?> upsertRow(
    _is.DatabaseSession session,
    CheckIn row, {
    required _is.ColumnSelections<CheckInTable> conflictColumns,
    _is.ColumnSelections<CheckInTable>? updateColumns,
    _is.WhereExpressionBuilder<CheckInTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CheckIn>(
      row,
      conflictColumns: conflictColumns(CheckIn.t),
      updateColumns: updateColumns?.call(CheckIn.t),
      updateWhere: updateWhere?.call(CheckIn.t),
      transaction: transaction,
    );
  }

  /// Updates all [CheckIn]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CheckIn>> update(
    _is.DatabaseSession session,
    List<CheckIn> rows, {
    _is.ColumnSelections<CheckInTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CheckIn>(
      rows,
      columns: columns?.call(CheckIn.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CheckIn]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CheckIn> updateRow(
    _is.DatabaseSession session,
    CheckIn row, {
    _is.ColumnSelections<CheckInTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CheckIn>(
      row,
      columns: columns?.call(CheckIn.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CheckIn] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CheckIn?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CheckInUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CheckIn>(
      id,
      columnValues: columnValues(CheckIn.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CheckIn]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CheckIn>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CheckInUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CheckInTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CheckInTable>? orderBy,
    _is.OrderByListBuilder<CheckInTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CheckIn>(
      columnValues: columnValues(CheckIn.t.updateTable),
      where: where(CheckIn.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CheckIn.t),
      orderByList: orderByList?.call(CheckIn.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CheckIn]s in the list and returns the deleted rows.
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
  Future<List<CheckIn>> delete(
    _is.DatabaseSession session,
    List<CheckIn> rows, {
    _is.OrderByBuilder<CheckInTable>? orderBy,
    _is.OrderByListBuilder<CheckInTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CheckIn>(
      rows,
      orderBy: orderBy?.call(CheckIn.t),
      orderByList: orderByList?.call(CheckIn.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CheckIn].
  Future<CheckIn> deleteRow(
    _is.DatabaseSession session,
    CheckIn row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CheckIn>(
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
  Future<List<CheckIn>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CheckInTable> where,
    _is.OrderByBuilder<CheckInTable>? orderBy,
    _is.OrderByListBuilder<CheckInTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CheckIn>(
      where: where(CheckIn.t),
      orderBy: orderBy?.call(CheckIn.t),
      orderByList: orderByList?.call(CheckIn.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CheckInTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CheckIn>(
      where: where?.call(CheckIn.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CheckIn] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CheckInTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CheckIn>(
      where: where(CheckIn.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
