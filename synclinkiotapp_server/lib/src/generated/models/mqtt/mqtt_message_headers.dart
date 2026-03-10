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

abstract class MqttMessageHeaders
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  MqttMessageHeaders._({
    required this.sn,
    int? ts,
    String? target,
  }) : ts = ts ?? -1,
       target = target ?? '';

  factory MqttMessageHeaders({
    required String sn,
    int? ts,
    String? target,
  }) = _MqttMessageHeadersImpl;

  factory MqttMessageHeaders.fromJson(Map<String, dynamic> jsonSerialization) {
    return MqttMessageHeaders(
      sn: jsonSerialization['sn'] as String,
      ts: jsonSerialization['ts'] as int?,
      target: jsonSerialization['target'] as String?,
    );
  }

  String sn;

  int ts;

  String target;

  /// Returns a shallow copy of this [MqttMessageHeaders]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  MqttMessageHeaders copyWith({
    String? sn,
    int? ts,
    String? target,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MqttMessageHeaders',
      'sn': sn,
      'ts': ts,
      'target': target,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MqttMessageHeaders',
      'sn': sn,
      'ts': ts,
      'target': target,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _MqttMessageHeadersImpl extends MqttMessageHeaders {
  _MqttMessageHeadersImpl({
    required String sn,
    int? ts,
    String? target,
  }) : super._(
         sn: sn,
         ts: ts,
         target: target,
       );

  /// Returns a shallow copy of this [MqttMessageHeaders]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  MqttMessageHeaders copyWith({
    String? sn,
    int? ts,
    String? target,
  }) {
    return MqttMessageHeaders(
      sn: sn ?? this.sn,
      ts: ts ?? this.ts,
      target: target ?? this.target,
    );
  }
}
