/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:waitsafe_client/src/protocol/journey.dart' as _ictmastg;
import 'package:waitsafe_client/src/protocol/trusted_contact.dart' as _idlx76g5;
import 'alert_event.dart' as _i52c55ru;
import 'check_in.dart' as _if7ha0eo;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'journey.dart' as _iuh01ynj;
import 'journey_contact.dart' as _iyg3o1ta;
import 'journey_state.dart' as _igvmqn6e;
import 'journey_timeline.dart' as _ir5nwph5;
import 'location_ping.dart' as _i775ycu8;
import 'trusted_contact.dart' as _ikphhjbq;
import 'user.dart' as _iv73i78m;
export 'alert_event.dart';
export 'check_in.dart';
export 'greetings/greeting.dart';
export 'journey.dart';
export 'journey_contact.dart';
export 'journey_state.dart';
export 'journey_timeline.dart';
export 'location_ping.dart';
export 'trusted_contact.dart';
export 'user.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_i52c55ru.AlertEvent>,
          _isc.getType<_if7ha0eo.CheckIn>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_iuh01ynj.Journey>,
          _isc.getType<_iyg3o1ta.JourneyContact>,
          _isc.getType<_igvmqn6e.JourneyState>,
          _isc.getType<_ir5nwph5.JourneyTimeline>,
          _isc.getType<_i775ycu8.LocationPing>,
          _isc.getType<_ikphhjbq.TrustedContact>,
          _isc.getType<_iv73i78m.User>,
          _isc.getType<_i52c55ru.AlertEvent?>,
          _isc.getType<_if7ha0eo.CheckIn?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_iuh01ynj.Journey?>,
          _isc.getType<_iyg3o1ta.JourneyContact?>,
          _isc.getType<_igvmqn6e.JourneyState?>,
          _isc.getType<_ir5nwph5.JourneyTimeline?>,
          _isc.getType<_i775ycu8.LocationPing?>,
          _isc.getType<_ikphhjbq.TrustedContact?>,
          _isc.getType<_iv73i78m.User?>,
          _isc.getType<List<_if7ha0eo.CheckIn>>,
          _isc.getType<List<_i775ycu8.LocationPing>>,
          _isc.getType<List<_i52c55ru.AlertEvent>>,
          _isc.getType<List<_idlx76g5.TrustedContact>>,
          _isc.getType<List<int>>,
          _isc.getType<List<_ictmastg.Journey>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'AlertEvent',
          'CheckIn',
          'Greeting',
          'Journey',
          'JourneyContact',
          'JourneyState',
          'JourneyTimeline',
          'LocationPing',
          'TrustedContact',
          'User',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i52c55ru.AlertEvent) {
      return _i52c55ru.AlertEvent.fromJson(data) as T;
    }
    if (t == _if7ha0eo.CheckIn) {
      return _if7ha0eo.CheckIn.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _iuh01ynj.Journey) {
      return _iuh01ynj.Journey.fromJson(data) as T;
    }
    if (t == _iyg3o1ta.JourneyContact) {
      return _iyg3o1ta.JourneyContact.fromJson(data) as T;
    }
    if (t == _igvmqn6e.JourneyState) {
      return _igvmqn6e.JourneyState.fromJson(data) as T;
    }
    if (t == _ir5nwph5.JourneyTimeline) {
      return _ir5nwph5.JourneyTimeline.fromJson(data) as T;
    }
    if (t == _i775ycu8.LocationPing) {
      return _i775ycu8.LocationPing.fromJson(data) as T;
    }
    if (t == _ikphhjbq.TrustedContact) {
      return _ikphhjbq.TrustedContact.fromJson(data) as T;
    }
    if (t == _iv73i78m.User) {
      return _iv73i78m.User.fromJson(data) as T;
    }
    if (t == _isc.getType<_i52c55ru.AlertEvent?>()) {
      return (data != null ? _i52c55ru.AlertEvent.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_if7ha0eo.CheckIn?>()) {
      return (data != null ? _if7ha0eo.CheckIn.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iuh01ynj.Journey?>()) {
      return (data != null ? _iuh01ynj.Journey.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iyg3o1ta.JourneyContact?>()) {
      return (data != null ? _iyg3o1ta.JourneyContact.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_igvmqn6e.JourneyState?>()) {
      return (data != null ? _igvmqn6e.JourneyState.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ir5nwph5.JourneyTimeline?>()) {
      return (data != null ? _ir5nwph5.JourneyTimeline.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i775ycu8.LocationPing?>()) {
      return (data != null ? _i775ycu8.LocationPing.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ikphhjbq.TrustedContact?>()) {
      return (data != null ? _ikphhjbq.TrustedContact.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iv73i78m.User?>()) {
      return (data != null ? _iv73i78m.User.fromJson(data) : null) as T;
    }
    if (t == List<_if7ha0eo.CheckIn>) {
      return (data as List)
              .map((e) => deserialize<_if7ha0eo.CheckIn>(e))
              .toList()
          as T;
    }
    if (t == List<_i775ycu8.LocationPing>) {
      return (data as List)
              .map((e) => deserialize<_i775ycu8.LocationPing>(e))
              .toList()
          as T;
    }
    if (t == List<_i52c55ru.AlertEvent>) {
      return (data as List)
              .map((e) => deserialize<_i52c55ru.AlertEvent>(e))
              .toList()
          as T;
    }
    if (t == List<_idlx76g5.TrustedContact>) {
      return (data as List)
              .map((e) => deserialize<_idlx76g5.TrustedContact>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_ictmastg.Journey>) {
      return (data as List)
              .map((e) => deserialize<_ictmastg.Journey>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i52c55ru.AlertEvent => 'AlertEvent',
      _if7ha0eo.CheckIn => 'CheckIn',
      _izw8z7ou.Greeting => 'Greeting',
      _iuh01ynj.Journey => 'Journey',
      _iyg3o1ta.JourneyContact => 'JourneyContact',
      _igvmqn6e.JourneyState => 'JourneyState',
      _ir5nwph5.JourneyTimeline => 'JourneyTimeline',
      _i775ycu8.LocationPing => 'LocationPing',
      _ikphhjbq.TrustedContact => 'TrustedContact',
      _iv73i78m.User => 'User',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('waitsafe.', '');
    }

    switch (data) {
      case _i52c55ru.AlertEvent():
        return 'AlertEvent';
      case _if7ha0eo.CheckIn():
        return 'CheckIn';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _iuh01ynj.Journey():
        return 'Journey';
      case _iyg3o1ta.JourneyContact():
        return 'JourneyContact';
      case _igvmqn6e.JourneyState():
        return 'JourneyState';
      case _ir5nwph5.JourneyTimeline():
        return 'JourneyTimeline';
      case _i775ycu8.LocationPing():
        return 'LocationPing';
      case _ikphhjbq.TrustedContact():
        return 'TrustedContact';
      case _iv73i78m.User():
        return 'User';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AlertEvent') {
      return deserialize<_i52c55ru.AlertEvent>(data['data']);
    }
    if (dataClassName == 'CheckIn') {
      return deserialize<_if7ha0eo.CheckIn>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'Journey') {
      return deserialize<_iuh01ynj.Journey>(data['data']);
    }
    if (dataClassName == 'JourneyContact') {
      return deserialize<_iyg3o1ta.JourneyContact>(data['data']);
    }
    if (dataClassName == 'JourneyState') {
      return deserialize<_igvmqn6e.JourneyState>(data['data']);
    }
    if (dataClassName == 'JourneyTimeline') {
      return deserialize<_ir5nwph5.JourneyTimeline>(data['data']);
    }
    if (dataClassName == 'LocationPing') {
      return deserialize<_i775ycu8.LocationPing>(data['data']);
    }
    if (dataClassName == 'TrustedContact') {
      return deserialize<_ikphhjbq.TrustedContact>(data['data']);
    }
    if (dataClassName == 'User') {
      return deserialize<_iv73i78m.User>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('waitsafe', this);
    _iacc.Protocol().registerHostProtocol('waitsafe', this);
  }

  @override
  String getModuleName() => 'waitsafe';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
