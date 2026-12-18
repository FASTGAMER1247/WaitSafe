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

abstract class LocationPing
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      recordedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['recordedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int journeyId;

  double lat;

  double lng;

  double? accuracyMeters;

  DateTime recordedAt;

  /// Returns a shallow copy of this [LocationPing]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
