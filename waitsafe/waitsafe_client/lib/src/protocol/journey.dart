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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'journey_state.dart' as _igvmqn6e;

abstract class Journey
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      etaAt: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['etaAt']),
      checkInIntervalSeconds:
          jsonSerialization['checkInIntervalSeconds'] as int,
      gracePeriodSeconds: jsonSerialization['gracePeriodSeconds'] as int,
      nextDeadlineAt: jsonSerialization['nextDeadlineAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['nextDeadlineAt'],
            ),
      demoMode: _isc.BoolJsonExtension.fromJson(jsonSerialization['demoMode']),
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      endedAt: jsonSerialization['endedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['endedAt']),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [Journey]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Journey copyWith({
    int? id,
    int? userId,
    String? destination,
    _igvmqn6e.JourneyState? state,
    DateTime? etaAt,
    int? checkInIntervalSeconds,
    int? gracePeriodSeconds,
    DateTime? nextDeadlineAt = const _isc.$UndefinedDateTime(),
    bool? demoMode,
    DateTime? startedAt = const _isc.$UndefinedDateTime(),
    DateTime? endedAt = const _isc.$UndefinedDateTime(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
  @override
  Journey copyWith({
    Object? id = _Undefined,
    int? userId,
    String? destination,
    _igvmqn6e.JourneyState? state,
    DateTime? etaAt,
    int? checkInIntervalSeconds,
    int? gracePeriodSeconds,
    DateTime? nextDeadlineAt = const _isc.$UndefinedDateTime(),
    bool? demoMode,
    DateTime? startedAt = const _isc.$UndefinedDateTime(),
    DateTime? endedAt = const _isc.$UndefinedDateTime(),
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
      nextDeadlineAt: nextDeadlineAt is _isc.UndefinedSentinel
          ? this.nextDeadlineAt
          : nextDeadlineAt,
      demoMode: demoMode ?? this.demoMode,
      startedAt: startedAt is _isc.UndefinedSentinel
          ? this.startedAt
          : startedAt,
      endedAt: endedAt is _isc.UndefinedSentinel ? this.endedAt : endedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
