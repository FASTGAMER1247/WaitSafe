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

abstract class AlertEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AlertEvent._({
    this.id,
    required this.journeyId,
    required this.type,
    required this.deadlineKey,
    this.lat,
    this.lng,
    required this.sentAt,
    required this.status,
  });

  factory AlertEvent({
    int? id,
    required int journeyId,
    required String type,
    required String deadlineKey,
    double? lat,
    double? lng,
    required DateTime sentAt,
    required String status,
  }) = _AlertEventImpl;

  factory AlertEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return AlertEvent(
      id: jsonSerialization['id'] as int?,
      journeyId: jsonSerialization['journeyId'] as int,
      type: jsonSerialization['type'] as String,
      deadlineKey: jsonSerialization['deadlineKey'] as String,
      lat: (jsonSerialization['lat'] as num?)?.toDouble(),
      lng: (jsonSerialization['lng'] as num?)?.toDouble(),
      sentAt: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['sentAt']),
      status: jsonSerialization['status'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int journeyId;

  String type;

  String deadlineKey;

  double? lat;

  double? lng;

  DateTime sentAt;

  String status;

  /// Returns a shallow copy of this [AlertEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AlertEvent copyWith({
    int? id,
    int? journeyId,
    String? type,
    String? deadlineKey,
    double? lat,
    double? lng,
    DateTime? sentAt,
    String? status,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AlertEvent',
      if (id != null) 'id': id,
      'journeyId': journeyId,
      'type': type,
      'deadlineKey': deadlineKey,
      if (lat != null) 'lat': lat,
      if (lng != null) 'lng': lng,
      'sentAt': sentAt.toJson(),
      'status': status,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AlertEvent',
      if (id != null) 'id': id,
      'journeyId': journeyId,
      'type': type,
      'deadlineKey': deadlineKey,
      if (lat != null) 'lat': lat,
      if (lng != null) 'lng': lng,
      'sentAt': sentAt.toJson(),
      'status': status,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AlertEventImpl extends AlertEvent {
  _AlertEventImpl({
    int? id,
    required int journeyId,
    required String type,
    required String deadlineKey,
    double? lat,
    double? lng,
    required DateTime sentAt,
    required String status,
  }) : super._(
         id: id,
         journeyId: journeyId,
         type: type,
         deadlineKey: deadlineKey,
         lat: lat,
         lng: lng,
         sentAt: sentAt,
         status: status,
       );

  /// Returns a shallow copy of this [AlertEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AlertEvent copyWith({
    Object? id = _Undefined,
    int? journeyId,
    String? type,
    String? deadlineKey,
    Object? lat = _Undefined,
    Object? lng = _Undefined,
    DateTime? sentAt,
    String? status,
  }) {
    return AlertEvent(
      id: id is int? ? id : this.id,
      journeyId: journeyId ?? this.journeyId,
      type: type ?? this.type,
      deadlineKey: deadlineKey ?? this.deadlineKey,
      lat: lat is double? ? lat : this.lat,
      lng: lng is double? ? lng : this.lng,
      sentAt: sentAt ?? this.sentAt,
      status: status ?? this.status,
    );
  }
}
