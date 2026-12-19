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
import 'package:waitsafe_client/src/protocol/protocol.dart' as _ipvr6id2;
import 'alert_event.dart' as _i52c55ru;
import 'check_in.dart' as _if7ha0eo;
import 'journey.dart' as _iuh01ynj;
import 'location_ping.dart' as _i775ycu8;

abstract class JourneyTimeline
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  JourneyTimeline._({
    required this.journey,
    required this.checkIns,
    required this.locationPings,
    required this.alertEvents,
  });

  factory JourneyTimeline({
    required _iuh01ynj.Journey journey,
    required List<_if7ha0eo.CheckIn> checkIns,
    required List<_i775ycu8.LocationPing> locationPings,
    required List<_i52c55ru.AlertEvent> alertEvents,
  }) = _JourneyTimelineImpl;

  factory JourneyTimeline.fromJson(Map<String, dynamic> jsonSerialization) {
    return JourneyTimeline(
      journey: _ipvr6id2.Protocol().deserialize<_iuh01ynj.Journey>(
        jsonSerialization['journey'],
      ),
      checkIns: _ipvr6id2.Protocol().deserialize<List<_if7ha0eo.CheckIn>>(
        jsonSerialization['checkIns'],
      ),
      locationPings: _ipvr6id2.Protocol()
          .deserialize<List<_i775ycu8.LocationPing>>(
            jsonSerialization['locationPings'],
          ),
      alertEvents: _ipvr6id2.Protocol().deserialize<List<_i52c55ru.AlertEvent>>(
        jsonSerialization['alertEvents'],
      ),
    );
  }

  _iuh01ynj.Journey journey;

  List<_if7ha0eo.CheckIn> checkIns;

  List<_i775ycu8.LocationPing> locationPings;

  List<_i52c55ru.AlertEvent> alertEvents;

  /// Returns a shallow copy of this [JourneyTimeline]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  JourneyTimeline copyWith({
    _iuh01ynj.Journey? journey,
    List<_if7ha0eo.CheckIn>? checkIns,
    List<_i775ycu8.LocationPing>? locationPings,
    List<_i52c55ru.AlertEvent>? alertEvents,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'JourneyTimeline',
      'journey': journey.toJson(),
      'checkIns': checkIns.toJson(valueToJson: (v) => v.toJson()),
      'locationPings': locationPings.toJson(valueToJson: (v) => v.toJson()),
      'alertEvents': alertEvents.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'JourneyTimeline',
      'journey': journey.toJsonForProtocol(),
      'checkIns': checkIns.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'locationPings': locationPings.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'alertEvents': alertEvents.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _JourneyTimelineImpl extends JourneyTimeline {
  _JourneyTimelineImpl({
    required _iuh01ynj.Journey journey,
    required List<_if7ha0eo.CheckIn> checkIns,
    required List<_i775ycu8.LocationPing> locationPings,
    required List<_i52c55ru.AlertEvent> alertEvents,
  }) : super._(
         journey: journey,
         checkIns: checkIns,
         locationPings: locationPings,
         alertEvents: alertEvents,
       );

  /// Returns a shallow copy of this [JourneyTimeline]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  JourneyTimeline copyWith({
    _iuh01ynj.Journey? journey,
    List<_if7ha0eo.CheckIn>? checkIns,
    List<_i775ycu8.LocationPing>? locationPings,
    List<_i52c55ru.AlertEvent>? alertEvents,
  }) {
    return JourneyTimeline(
      journey: journey ?? this.journey.copyWith(),
      checkIns: checkIns ?? this.checkIns.map((e0) => e0.copyWith()).toList(),
      locationPings:
          locationPings ??
          this.locationPings.map((e0) => e0.copyWith()).toList(),
      alertEvents:
          alertEvents ?? this.alertEvents.map((e0) => e0.copyWith()).toList(),
    );
  }
}
