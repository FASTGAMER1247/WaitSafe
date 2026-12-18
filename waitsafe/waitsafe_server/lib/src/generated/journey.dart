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
import 'journey_state.dart' as _igvmqn6e;

abstract class Journey
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Journey._({
    this.id,
    required this.userId,
    required this.destination,
    required this.state,
    required this.etaAt,
    required this.checkInIntervalSeconds,
    required this.gracePeriodSeconds,
    this.nextDeadlineAt,
    required this.demoMode,
    this.startedAt,
    this.endedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Journey({
    int? id,
    required int userId,
    required String destination,
    required _igvmqn6e.JourneyState state,
    required DateTime etaAt,
    required int checkInIntervalSeconds,
    required int gracePeriodSeconds,
    DateTime? nextDeadlineAt,
    required bool demoMode,
    DateTime? startedAt,
    DateTime? endedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _JourneyImpl;

  factory Journey.fromJson(Map<String, dynamic> jsonSerialization) {
    return Journey(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      destination: jsonSerialization['destination'] as String,
      state: _igvmqn6e.JourneyState.fromJson(
        (jsonSerialization['state'] as String),
      ),
      etaAt: _is.DateTimeJsonExtension.fromJson(jsonSerialization['etaAt']),
      checkInIntervalSeconds:
          jsonSerialization['checkInIntervalSeconds'] as int,
      gracePeriodSeconds: jsonSerialization['gracePeriodSeconds'] as int,
      nextDeadlineAt: jsonSerialization['nextDeadlineAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['nextDeadlineAt'],
            ),
      demoMode: _is.BoolJsonExtension.fromJson(jsonSerialization['demoMode']),
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      endedAt: jsonSerialization['endedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['endedAt']),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = JourneyTable();

  static const db = JourneyRepository._();

  @override
  int? id;

  int userId;

  String destination;

  _igvmqn6e.JourneyState state;

  DateTime etaAt;

  int checkInIntervalSeconds;

  int gracePeriodSeconds;

  DateTime? nextDeadlineAt;

  bool demoMode;

  DateTime? startedAt;

  DateTime? endedAt;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Journey]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Journey copyWith({
    int? id,
    int? userId,
    String? destination,
    _igvmqn6e.JourneyState? state,
    DateTime? etaAt,
    int? checkInIntervalSeconds,
    int? gracePeriodSeconds,
    DateTime? nextDeadlineAt = const _is.$UndefinedDateTime(),
    bool? demoMode,
    DateTime? startedAt = const _is.$UndefinedDateTime(),
    DateTime? endedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Journey',
      if (id != null) 'id': id,
      'userId': userId,
      'destination': destination,
      'state': state.toJson(),
      'etaAt': etaAt.toJson(),
      'checkInIntervalSeconds': checkInIntervalSeconds,
      'gracePeriodSeconds': gracePeriodSeconds,
      if (nextDeadlineAt != null) 'nextDeadlineAt': nextDeadlineAt?.toJson(),
      'demoMode': demoMode,
      if (startedAt != null) 'startedAt': startedAt?.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Journey',
      if (id != null) 'id': id,
      'userId': userId,
      'destination': destination,
      'state': state.toJson(),
      'etaAt': etaAt.toJson(),
      'checkInIntervalSeconds': checkInIntervalSeconds,
      'gracePeriodSeconds': gracePeriodSeconds,
      if (nextDeadlineAt != null) 'nextDeadlineAt': nextDeadlineAt?.toJson(),
      'demoMode': demoMode,
      if (startedAt != null) 'startedAt': startedAt?.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static JourneyInclude include() {
    return JourneyInclude._();
  }

  static JourneyIncludeList includeList({
    _is.WhereExpressionBuilder<JourneyTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<JourneyTable>? orderBy,
    _is.OrderByListBuilder<JourneyTable>? orderByList,
    JourneyInclude? include,
  }) {
    return JourneyIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Journey.t),
      orderByList: orderByList?.call(Journey.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _JourneyImpl extends Journey {
  _JourneyImpl({
    int? id,
    required int userId,
    required String destination,
    required _igvmqn6e.JourneyState state,
    required DateTime etaAt,
    required int checkInIntervalSeconds,
    required int gracePeriodSeconds,
    DateTime? nextDeadlineAt,
    required bool demoMode,
    DateTime? startedAt,
    DateTime? endedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         userId: userId,
         destination: destination,
         state: state,
         etaAt: etaAt,
         checkInIntervalSeconds: checkInIntervalSeconds,
         gracePeriodSeconds: gracePeriodSeconds,
         nextDeadlineAt: nextDeadlineAt,
         demoMode: demoMode,
         startedAt: startedAt,
         endedAt: endedAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Journey]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Journey copyWith({
    Object? id = _Undefined,
    int? userId,
    String? destination,
    _igvmqn6e.JourneyState? state,
    DateTime? etaAt,
    int? checkInIntervalSeconds,
    int? gracePeriodSeconds,
    DateTime? nextDeadlineAt = const _is.$UndefinedDateTime(),
    bool? demoMode,
    DateTime? startedAt = const _is.$UndefinedDateTime(),
    DateTime? endedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Journey(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      destination: destination ?? this.destination,
      state: state ?? this.state,
      etaAt: etaAt ?? this.etaAt,
      checkInIntervalSeconds:
          checkInIntervalSeconds ?? this.checkInIntervalSeconds,
      gracePeriodSeconds: gracePeriodSeconds ?? this.gracePeriodSeconds,
      nextDeadlineAt: nextDeadlineAt is _is.UndefinedSentinel
          ? this.nextDeadlineAt
          : nextDeadlineAt,
      demoMode: demoMode ?? this.demoMode,
      startedAt: startedAt is _is.UndefinedSentinel
          ? this.startedAt
          : startedAt,
      endedAt: endedAt is _is.UndefinedSentinel ? this.endedAt : endedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class JourneyUpdateTable extends _is.UpdateTable<JourneyTable> {
  JourneyUpdateTable(super.table);

  _is.ColumnValue<int, int> userId(int value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<String, String> destination(String value) => _is.ColumnValue(
    table.destination,
    value,
  );

  _is.ColumnValue<_igvmqn6e.JourneyState, _igvmqn6e.JourneyState> state(
    _igvmqn6e.JourneyState value,
  ) => _is.ColumnValue(
    table.state,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> etaAt(DateTime value) => _is.ColumnValue(
    table.etaAt,
    value,
  );

  _is.ColumnValue<int, int> checkInIntervalSeconds(int value) =>
      _is.ColumnValue(
        table.checkInIntervalSeconds,
        value,
      );

  _is.ColumnValue<int, int> gracePeriodSeconds(int value) => _is.ColumnValue(
    table.gracePeriodSeconds,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> nextDeadlineAt(DateTime? value) =>
      _is.ColumnValue(
        table.nextDeadlineAt,
        value,
      );

  _is.ColumnValue<bool, bool> demoMode(bool value) => _is.ColumnValue(
    table.demoMode,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> startedAt(DateTime? value) =>
      _is.ColumnValue(
        table.startedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> endedAt(DateTime? value) =>
      _is.ColumnValue(
        table.endedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class JourneyTable extends _is.Table<int?> {
  JourneyTable({super.tableRelation}) : super(tableName: 'journey') {
    updateTable = JourneyUpdateTable(this);
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    destination = _is.ColumnString(
      'destination',
      this,
    );
    state = _is.ColumnEnum(
      'state',
      this,
      _is.EnumSerialization.byName,
    );
    etaAt = _is.ColumnDateTime(
      'etaAt',
      this,
    );
    checkInIntervalSeconds = _is.ColumnInt(
      'checkInIntervalSeconds',
      this,
    );
    gracePeriodSeconds = _is.ColumnInt(
      'gracePeriodSeconds',
      this,
    );
    nextDeadlineAt = _is.ColumnDateTime(
      'nextDeadlineAt',
      this,
    );
    demoMode = _is.ColumnBool(
      'demoMode',
      this,
    );
    startedAt = _is.ColumnDateTime(
      'startedAt',
      this,
    );
    endedAt = _is.ColumnDateTime(
      'endedAt',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final JourneyUpdateTable updateTable;

  late final _is.ColumnInt userId;

  late final _is.ColumnString destination;

  late final _is.ColumnEnum<_igvmqn6e.JourneyState> state;

  late final _is.ColumnDateTime etaAt;

  late final _is.ColumnInt checkInIntervalSeconds;

  late final _is.ColumnInt gracePeriodSeconds;

  late final _is.ColumnDateTime nextDeadlineAt;

  late final _is.ColumnBool demoMode;

  late final _is.ColumnDateTime startedAt;

  late final _is.ColumnDateTime endedAt;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    destination,
    state,
    etaAt,
    checkInIntervalSeconds,
    gracePeriodSeconds,
    nextDeadlineAt,
    demoMode,
    startedAt,
    endedAt,
    createdAt,
    updatedAt,
  ];
}

class JourneyInclude extends _is.IncludeObject {
  JourneyInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Journey.t;
}

class JourneyIncludeList extends _is.IncludeList {
  JourneyIncludeList._({
    _is.WhereExpressionBuilder<JourneyTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Journey.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Journey.t;
}

class JourneyRepository {
  const JourneyRepository._();

  /// Returns a list of [Journey]s matching the given query parameters.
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
  Future<List<Journey>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<JourneyTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<JourneyTable>? orderBy,
    _is.OrderByListBuilder<JourneyTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Journey>(
      where: where?.call(Journey.t),
      orderBy: orderBy?.call(Journey.t),
      orderByList: orderByList?.call(Journey.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Journey]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Journey.t`.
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
  _ida.Stream<List<Journey>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<JourneyTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<JourneyTable>? orderBy,
    _is.OrderByListBuilder<JourneyTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Journey>(
      where: where?.call(Journey.t),
      orderBy: orderBy?.call(Journey.t),
      orderByList: orderByList?.call(Journey.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Journey] matching the given query parameters.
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
  Future<Journey?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<JourneyTable>? where,
    int? offset,
    _is.OrderByBuilder<JourneyTable>? orderBy,
    _is.OrderByListBuilder<JourneyTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Journey>(
      where: where?.call(Journey.t),
      orderBy: orderBy?.call(Journey.t),
      orderByList: orderByList?.call(Journey.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Journey] by its [id] or null if no such row exists.
  Future<Journey?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Journey>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Journey]s in the list and returns the inserted rows.
  ///
  /// The returned [Journey]s will have their `id` fields set.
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
  Future<List<Journey>> insert(
    _is.DatabaseSession session,
    List<Journey> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Journey>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Journey] and returns the inserted row.
  ///
  /// The returned [Journey] will have its `id` field set.
  Future<Journey> insertRow(
    _is.DatabaseSession session,
    Journey row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Journey>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Journey]s in the list and returns the resulting rows.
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
  /// The returned [Journey]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Journey>> upsert(
    _is.DatabaseSession session,
    List<Journey> rows, {
    required _is.ColumnSelections<JourneyTable> conflictColumns,
    _is.ColumnSelections<JourneyTable>? updateColumns,
    _is.WhereExpressionBuilder<JourneyTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Journey>(
      rows,
      conflictColumns: conflictColumns(Journey.t),
      updateColumns: updateColumns?.call(Journey.t),
      updateWhere: updateWhere?.call(Journey.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Journey] and returns the resulting row.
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
  /// The returned [Journey] will have its `id` field set.
  Future<Journey?> upsertRow(
    _is.DatabaseSession session,
    Journey row, {
    required _is.ColumnSelections<JourneyTable> conflictColumns,
    _is.ColumnSelections<JourneyTable>? updateColumns,
    _is.WhereExpressionBuilder<JourneyTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Journey>(
      row,
      conflictColumns: conflictColumns(Journey.t),
      updateColumns: updateColumns?.call(Journey.t),
      updateWhere: updateWhere?.call(Journey.t),
      transaction: transaction,
    );
  }

  /// Updates all [Journey]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Journey>> update(
    _is.DatabaseSession session,
    List<Journey> rows, {
    _is.ColumnSelections<JourneyTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Journey>(
      rows,
      columns: columns?.call(Journey.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Journey]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Journey> updateRow(
    _is.DatabaseSession session,
    Journey row, {
    _is.ColumnSelections<JourneyTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Journey>(
      row,
      columns: columns?.call(Journey.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Journey] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Journey?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<JourneyUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Journey>(
      id,
      columnValues: columnValues(Journey.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Journey]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Journey>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<JourneyUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<JourneyTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<JourneyTable>? orderBy,
    _is.OrderByListBuilder<JourneyTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Journey>(
      columnValues: columnValues(Journey.t.updateTable),
      where: where(Journey.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Journey.t),
      orderByList: orderByList?.call(Journey.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Journey]s in the list and returns the deleted rows.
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
  Future<List<Journey>> delete(
    _is.DatabaseSession session,
    List<Journey> rows, {
    _is.OrderByBuilder<JourneyTable>? orderBy,
    _is.OrderByListBuilder<JourneyTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Journey>(
      rows,
      orderBy: orderBy?.call(Journey.t),
      orderByList: orderByList?.call(Journey.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Journey].
  Future<Journey> deleteRow(
    _is.DatabaseSession session,
    Journey row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Journey>(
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
  Future<List<Journey>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<JourneyTable> where,
    _is.OrderByBuilder<JourneyTable>? orderBy,
    _is.OrderByListBuilder<JourneyTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Journey>(
      where: where(Journey.t),
      orderBy: orderBy?.call(Journey.t),
      orderByList: orderByList?.call(Journey.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<JourneyTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Journey>(
      where: where?.call(Journey.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Journey] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<JourneyTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Journey>(
      where: where(Journey.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
