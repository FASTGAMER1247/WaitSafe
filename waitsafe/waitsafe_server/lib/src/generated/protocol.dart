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
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'package:waitsafe_server/src/generated/journey.dart' as _i28xvvec;
import 'package:waitsafe_server/src/generated/trusted_contact.dart'
    as _ieph6xy2;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_i52c55ru.AlertEvent>,
          _is.getType<_if7ha0eo.CheckIn>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_iuh01ynj.Journey>,
          _is.getType<_iyg3o1ta.JourneyContact>,
          _is.getType<_igvmqn6e.JourneyState>,
          _is.getType<_ir5nwph5.JourneyTimeline>,
          _is.getType<_i775ycu8.LocationPing>,
          _is.getType<_ikphhjbq.TrustedContact>,
          _is.getType<_iv73i78m.User>,
          _is.getType<_i52c55ru.AlertEvent?>,
          _is.getType<_if7ha0eo.CheckIn?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_iuh01ynj.Journey?>,
          _is.getType<_iyg3o1ta.JourneyContact?>,
          _is.getType<_igvmqn6e.JourneyState?>,
          _is.getType<_ir5nwph5.JourneyTimeline?>,
          _is.getType<_i775ycu8.LocationPing?>,
          _is.getType<_ikphhjbq.TrustedContact?>,
          _is.getType<_iv73i78m.User?>,
          _is.getType<List<_if7ha0eo.CheckIn>>,
          _is.getType<List<_i775ycu8.LocationPing>>,
          _is.getType<List<_i52c55ru.AlertEvent>>,
          _is.getType<List<_ieph6xy2.TrustedContact>>,
          _is.getType<List<int>>,
          _is.getType<List<_i28xvvec.Journey>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'alert_event',
      dartName: 'AlertEvent',
      schema: 'public',
      module: 'waitsafe',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'journeyId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'type',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'deadlineKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'lat',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'lng',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'sentAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'alert_event_idempotency_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'journeyId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'type',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'deadlineKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'check_in',
      dartName: 'CheckIn',
      schema: 'public',
      module: 'waitsafe',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'journeyId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'deadlineAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'confirmedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'check_in_journey_deadline_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'journeyId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'deadlineAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'journey',
      dartName: 'Journey',
      schema: 'public',
      module: 'waitsafe',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'destination',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'state',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:JourneyState',
        ),
        _isp.ColumnDefinition(
          name: 'etaAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'checkInIntervalSeconds',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'gracePeriodSeconds',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'nextDeadlineAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'demoMode',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'endedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'journey_user_state_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'state',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'journey_state_deadline_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'state',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'nextDeadlineAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'journey_contact',
      dartName: 'JourneyContact',
      schema: 'public',
      module: 'waitsafe',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'journeyId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'contactId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'journey_contact_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'journeyId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'contactId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'location_ping',
      dartName: 'LocationPing',
      schema: 'public',
      module: 'waitsafe',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'journeyId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'lat',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'lng',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'accuracyMeters',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'recordedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'location_ping_journey_time_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'journeyId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recordedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'trusted_contact',
      dartName: 'TrustedContact',
      schema: 'public',
      module: 'waitsafe',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'phone',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'trusted_contact_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'waitsafe_user',
      dartName: 'User',
      schema: 'public',
      module: 'waitsafe',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'waitsafe_user_auth_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_i52c55ru.AlertEvent?>()) {
      return (data != null ? _i52c55ru.AlertEvent.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_if7ha0eo.CheckIn?>()) {
      return (data != null ? _if7ha0eo.CheckIn.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iuh01ynj.Journey?>()) {
      return (data != null ? _iuh01ynj.Journey.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iyg3o1ta.JourneyContact?>()) {
      return (data != null ? _iyg3o1ta.JourneyContact.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_igvmqn6e.JourneyState?>()) {
      return (data != null ? _igvmqn6e.JourneyState.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ir5nwph5.JourneyTimeline?>()) {
      return (data != null ? _ir5nwph5.JourneyTimeline.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i775ycu8.LocationPing?>()) {
      return (data != null ? _i775ycu8.LocationPing.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ikphhjbq.TrustedContact?>()) {
      return (data != null ? _ikphhjbq.TrustedContact.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iv73i78m.User?>()) {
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
    if (t == List<_ieph6xy2.TrustedContact>) {
      return (data as List)
              .map((e) => deserialize<_ieph6xy2.TrustedContact>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_i28xvvec.Journey>) {
      return (data as List)
              .map((e) => deserialize<_i28xvvec.Journey>(e))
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
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('waitsafe', this);
    _iacs.Protocol().registerHostProtocol('waitsafe', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _i52c55ru.AlertEvent:
        return _i52c55ru.AlertEvent.t;
      case _if7ha0eo.CheckIn:
        return _if7ha0eo.CheckIn.t;
      case _iuh01ynj.Journey:
        return _iuh01ynj.Journey.t;
      case _iyg3o1ta.JourneyContact:
        return _iyg3o1ta.JourneyContact.t;
      case _i775ycu8.LocationPing:
        return _i775ycu8.LocationPing.t;
      case _ikphhjbq.TrustedContact:
        return _ikphhjbq.TrustedContact.t;
      case _iv73i78m.User:
        return _iv73i78m.User.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
