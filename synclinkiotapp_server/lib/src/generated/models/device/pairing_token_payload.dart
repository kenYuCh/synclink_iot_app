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

abstract class PairingTokenPayload
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  PairingTokenPayload._({
    required this.authUserId,
    required this.sn,
    required this.modelName,
  });

  factory PairingTokenPayload({
    required String authUserId,
    required String sn,
    required String modelName,
  }) = _PairingTokenPayloadImpl;

  factory PairingTokenPayload.fromJson(Map<String, dynamic> jsonSerialization) {
    return PairingTokenPayload(
      authUserId: jsonSerialization['authUserId'] as String,
      sn: jsonSerialization['sn'] as String,
      modelName: jsonSerialization['modelName'] as String,
    );
  }

  String authUserId;

  String sn;

  String modelName;

  /// Returns a shallow copy of this [PairingTokenPayload]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  PairingTokenPayload copyWith({
    String? authUserId,
    String? sn,
    String? modelName,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PairingTokenPayload',
      'authUserId': authUserId,
      'sn': sn,
      'modelName': modelName,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PairingTokenPayload',
      'authUserId': authUserId,
      'sn': sn,
      'modelName': modelName,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _PairingTokenPayloadImpl extends PairingTokenPayload {
  _PairingTokenPayloadImpl({
    required String authUserId,
    required String sn,
    required String modelName,
  }) : super._(
         authUserId: authUserId,
         sn: sn,
         modelName: modelName,
       );

  /// Returns a shallow copy of this [PairingTokenPayload]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  PairingTokenPayload copyWith({
    String? authUserId,
    String? sn,
    String? modelName,
  }) {
    return PairingTokenPayload(
      authUserId: authUserId ?? this.authUserId,
      sn: sn ?? this.sn,
      modelName: modelName ?? this.modelName,
    );
  }
}
