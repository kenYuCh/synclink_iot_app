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

enum Weekend implements _i1.SerializableModel {
  Sunday,
  Monday,
  Tuesday,
  Wednesday,
  Thursday,
  Friday,
  Saturday,
  EveryDay;

  static Weekend fromJson(String name) {
    switch (name) {
      case 'Sunday':
        return Weekend.Sunday;
      case 'Monday':
        return Weekend.Monday;
      case 'Tuesday':
        return Weekend.Tuesday;
      case 'Wednesday':
        return Weekend.Wednesday;
      case 'Thursday':
        return Weekend.Thursday;
      case 'Friday':
        return Weekend.Friday;
      case 'Saturday':
        return Weekend.Saturday;
      case 'EveryDay':
        return Weekend.EveryDay;
      default:
        throw ArgumentError('Value "$name" cannot be converted to "Weekend"');
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
