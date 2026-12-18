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

abstract class JourneyContact
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  JourneyContact._({
    this.id,
    required this.journeyId,
    required this.contactId,
  });

  factory JourneyContact({
    int? id,
    required int journeyId,
    required int contactId,
  }) = _JourneyContactImpl;

  factory JourneyContact.fromJson(Map<String, dynamic> jsonSerialization) {
    return JourneyContact(
      id: jsonSerialization['id'] as int?,
      journeyId: jsonSerialization['journeyId'] as int,
      contactId: jsonSerialization['contactId'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int journeyId;

  int contactId;

  /// Returns a shallow copy of this [JourneyContact]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  JourneyContact copyWith({
    int? id,
    int? journeyId,
    int? contactId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'JourneyContact',
      if (id != null) 'id': id,
      'journeyId': journeyId,
      'contactId': contactId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'JourneyContact',
      if (id != null) 'id': id,
      'journeyId': journeyId,
      'contactId': contactId,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _JourneyContactImpl extends JourneyContact {
  _JourneyContactImpl({
    int? id,
    required int journeyId,
    required int contactId,
  }) : super._(
         id: id,
         journeyId: journeyId,
         contactId: contactId,
       );

  /// Returns a shallow copy of this [JourneyContact]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  JourneyContact copyWith({
    Object? id = _Undefined,
    int? journeyId,
    int? contactId,
  }) {
    return JourneyContact(
      id: id is int? ? id : this.id,
      journeyId: journeyId ?? this.journeyId,
      contactId: contactId ?? this.contactId,
    );
  }
}
