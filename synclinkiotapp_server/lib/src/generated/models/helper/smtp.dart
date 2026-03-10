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

abstract class SMTP
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  SMTP._({
    required this.enable,
    required this.host,
    required this.port,
    this.username,
    this.password,
    this.from,
  });

  factory SMTP({
    required bool enable,
    required String host,
    required int port,
    String? username,
    String? password,
    String? from,
  }) = _SMTPImpl;

  factory SMTP.fromJson(Map<String, dynamic> jsonSerialization) {
    return SMTP(
      enable: jsonSerialization['enable'] as bool,
      host: jsonSerialization['host'] as String,
      port: jsonSerialization['port'] as int,
      username: jsonSerialization['username'] as String?,
      password: jsonSerialization['password'] as String?,
      from: jsonSerialization['from'] as String?,
    );
  }

  bool enable;

  String host;

  int port;

  String? username;

  String? password;

  String? from;

  /// Returns a shallow copy of this [SMTP]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SMTP copyWith({
    bool? enable,
    String? host,
    int? port,
    String? username,
    String? password,
    String? from,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SMTP',
      'enable': enable,
      'host': host,
      'port': port,
      if (username != null) 'username': username,
      if (password != null) 'password': password,
      if (from != null) 'from': from,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SMTP',
      'enable': enable,
      'host': host,
      'port': port,
      if (username != null) 'username': username,
      if (password != null) 'password': password,
      if (from != null) 'from': from,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SMTPImpl extends SMTP {
  _SMTPImpl({
    required bool enable,
    required String host,
    required int port,
    String? username,
    String? password,
    String? from,
  }) : super._(
         enable: enable,
         host: host,
         port: port,
         username: username,
         password: password,
         from: from,
       );

  /// Returns a shallow copy of this [SMTP]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SMTP copyWith({
    bool? enable,
    String? host,
    int? port,
    Object? username = _Undefined,
    Object? password = _Undefined,
    Object? from = _Undefined,
  }) {
    return SMTP(
      enable: enable ?? this.enable,
      host: host ?? this.host,
      port: port ?? this.port,
      username: username is String? ? username : this.username,
      password: password is String? ? password : this.password,
      from: from is String? ? from : this.from,
    );
  }
}
