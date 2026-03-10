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
import 'package:serverpod_client/serverpod_client.dart' as _i1;
import '../../models/mqtt/mqtt_message_headers.dart' as _i2;
import 'package:synclinkiotapp_client/src/protocol/protocol.dart' as _i3;

abstract class MqttTransport implements _i1.SerializableModel {
  MqttTransport._({
    this.id,
    required this.topic,
    String? cmd,
    required this.headers,
    required this.payload,
  }) : cmd = cmd ?? '';

  factory MqttTransport({
    int? id,
    required String topic,
    String? cmd,
    required _i2.MqttMessageHeaders headers,
    required String payload,
  }) = _MqttTransportImpl;

  factory MqttTransport.fromJson(Map<String, dynamic> jsonSerialization) {
    return MqttTransport(
      id: jsonSerialization['id'] as int?,
      topic: jsonSerialization['topic'] as String,
      cmd: jsonSerialization['cmd'] as String?,
      headers: _i3.Protocol().deserialize<_i2.MqttMessageHeaders>(
        jsonSerialization['headers'],
      ),
      payload: jsonSerialization['payload'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String topic;

  String cmd;

  _i2.MqttMessageHeaders headers;

  String payload;

  /// Returns a shallow copy of this [MqttTransport]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  MqttTransport copyWith({
    int? id,
    String? topic,
    String? cmd,
    _i2.MqttMessageHeaders? headers,
    String? payload,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MqttTransport',
      if (id != null) 'id': id,
      'topic': topic,
      'cmd': cmd,
      'headers': headers.toJson(),
      'payload': payload,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MqttTransportImpl extends MqttTransport {
  _MqttTransportImpl({
    int? id,
    required String topic,
    String? cmd,
    required _i2.MqttMessageHeaders headers,
    required String payload,
  }) : super._(
         id: id,
         topic: topic,
         cmd: cmd,
         headers: headers,
         payload: payload,
       );

  /// Returns a shallow copy of this [MqttTransport]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  MqttTransport copyWith({
    Object? id = _Undefined,
    String? topic,
    String? cmd,
    _i2.MqttMessageHeaders? headers,
    String? payload,
  }) {
    return MqttTransport(
      id: id is int? ? id : this.id,
      topic: topic ?? this.topic,
      cmd: cmd ?? this.cmd,
      headers: headers ?? this.headers.copyWith(),
      payload: payload ?? this.payload,
    );
  }
}
