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
import 'package:serverpod/serverpod.dart' as _is;

abstract class TestFutureCallLogPingModel
    implements _is.SerializableModel, _is.ProtocolSerialization {
  TestFutureCallLogPingModel._({required this.message});

  factory TestFutureCallLogPingModel({required String message}) =
      _TestFutureCallLogPingModelImpl;

  factory TestFutureCallLogPingModel.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TestFutureCallLogPingModel(
      message: jsonSerialization['message'] as String,
    );
  }

  String message;

  /// Returns a shallow copy of this [TestFutureCallLogPingModel]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TestFutureCallLogPingModel copyWith({String? message});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TestFutureCallLogPingModel',
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _TestFutureCallLogPingModelImpl extends TestFutureCallLogPingModel {
  _TestFutureCallLogPingModelImpl({required String message})
    : super._(message: message);

  /// Returns a shallow copy of this [TestFutureCallLogPingModel]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TestFutureCallLogPingModel copyWith({String? message}) {
    return TestFutureCallLogPingModel(message: message ?? this.message);
  }
}
