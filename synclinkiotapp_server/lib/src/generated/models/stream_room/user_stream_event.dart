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
import 'package:serverpod/serverpod.dart' as _i1;

abstract class UserStreamEvent
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  UserStreamEvent._({
    required this.type,
    this.sn,
    this.payloadJson,
    this.ts,
  });

  factory UserStreamEvent({
    required String type,
    String? sn,
    String? payloadJson,
    String? ts,
  }) = _UserStreamEventImpl;

  factory UserStreamEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserStreamEvent(
      type: jsonSerialization['type'] as String,
      sn: jsonSerialization['sn'] as String?,
      payloadJson: jsonSerialization['payloadJson'] as String?,
      ts: jsonSerialization['ts'] as String?,
    );
  }

  String type;

  String? sn;

  String? payloadJson;

  String? ts;

  /// Returns a shallow copy of this [UserStreamEvent]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  UserStreamEvent copyWith({
    String? type,
    String? sn,
    String? payloadJson,
    String? ts,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserStreamEvent',
      'type': type,
      if (sn != null) 'sn': sn,
      if (payloadJson != null) 'payloadJson': payloadJson,
      if (ts != null) 'ts': ts,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserStreamEvent',
      'type': type,
      if (sn != null) 'sn': sn,
      if (payloadJson != null) 'payloadJson': payloadJson,
      if (ts != null) 'ts': ts,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserStreamEventImpl extends UserStreamEvent {
  _UserStreamEventImpl({
    required String type,
    String? sn,
    String? payloadJson,
    String? ts,
  }) : super._(
         type: type,
         sn: sn,
         payloadJson: payloadJson,
         ts: ts,
       );

  /// Returns a shallow copy of this [UserStreamEvent]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  UserStreamEvent copyWith({
    String? type,
    Object? sn = _Undefined,
    Object? payloadJson = _Undefined,
    Object? ts = _Undefined,
  }) {
    return UserStreamEvent(
      type: type ?? this.type,
      sn: sn is String? ? sn : this.sn,
      payloadJson: payloadJson is String? ? payloadJson : this.payloadJson,
      ts: ts is String? ? ts : this.ts,
    );
  }
}
