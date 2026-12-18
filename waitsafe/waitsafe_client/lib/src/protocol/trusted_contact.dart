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

abstract class TrustedContact
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TrustedContact._({
    this.id,
    required this.userId,
    required this.name,
    required this.email,
    this.phone,
    required this.createdAt,
  });

  factory TrustedContact({
    int? id,
    required int userId,
    required String name,
    required String email,
    String? phone,
    required DateTime createdAt,
  }) = _TrustedContactImpl;

  factory TrustedContact.fromJson(Map<String, dynamic> jsonSerialization) {
    return TrustedContact(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      name: jsonSerialization['name'] as String,
      email: jsonSerialization['email'] as String,
      phone: jsonSerialization['phone'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userId;

  String name;

  String email;

  String? phone;

  DateTime createdAt;

  /// Returns a shallow copy of this [TrustedContact]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TrustedContact copyWith({
    int? id,
    int? userId,
    String? name,
    String? email,
    String? phone,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TrustedContact',
      if (id != null) 'id': id,
      'userId': userId,
      'name': name,
      'email': email,
      if (phone != null) 'phone': phone,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TrustedContact',
      if (id != null) 'id': id,
      'userId': userId,
      'name': name,
      'email': email,
      if (phone != null) 'phone': phone,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TrustedContactImpl extends TrustedContact {
  _TrustedContactImpl({
    int? id,
    required int userId,
    required String name,
    required String email,
    String? phone,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userId: userId,
         name: name,
         email: email,
         phone: phone,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [TrustedContact]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TrustedContact copyWith({
    Object? id = _Undefined,
    int? userId,
    String? name,
    String? email,
    Object? phone = _Undefined,
    DateTime? createdAt,
  }) {
    return TrustedContact(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone is String? ? phone : this.phone,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
