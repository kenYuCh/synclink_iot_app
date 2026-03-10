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

enum DeviceFeatureType implements _i1.SerializableModel {
  sense,
  actuator,
  actuator_adjust,
  params,
  controller,
  hub,
  gateway;

  static DeviceFeatureType fromJson(String name) {
    switch (name) {
      case 'sense':
        return DeviceFeatureType.sense;
      case 'actuator':
        return DeviceFeatureType.actuator;
      case 'actuator_adjust':
        return DeviceFeatureType.actuator_adjust;
      case 'params':
        return DeviceFeatureType.params;
      case 'controller':
        return DeviceFeatureType.controller;
      case 'hub':
        return DeviceFeatureType.hub;
      case 'gateway':
        return DeviceFeatureType.gateway;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "DeviceFeatureType"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
