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

abstract class CheckIn
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      deadlineAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['deadlineAt'],
      ),
      confirmedAt: jsonSerialization['confirmedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['confirmedAt'],
            ),
      status: jsonSerialization['status'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int journeyId;

  DateTime deadlineAt;

  DateTime? confirmedAt;

  String status;

  /// Returns a shallow copy of this [CheckIn]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CheckIn copyWith({
    int? id,
    int? journeyId,
    DateTime? deadlineAt,
    DateTime? confirmedAt = const _isc.$UndefinedDateTime(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
  @override
  CheckIn copyWith({
    Object? id = _Undefined,
    int? journeyId,
    DateTime? deadlineAt,
    DateTime? confirmedAt = const _isc.$UndefinedDateTime(),
    String? status,
  }) {
    return CheckIn(
      id: id is int? ? id : this.id,
      journeyId: journeyId ?? this.journeyId,
      deadlineAt: deadlineAt ?? this.deadlineAt,
      confirmedAt: confirmedAt is _isc.UndefinedSentinel
          ? this.confirmedAt
          : confirmedAt,
      status: status ?? this.status,
    );
  }
}
