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

enum FieldInputType implements _i1.SerializableModel {
  text,
  int,
  double,
  date,
  datetime,
  time,
  select,
  multiSelect,
  radio,
  password;

  static FieldInputType fromJson(String name) {
    switch (name) {
      case 'text':
        return FieldInputType.text;
      case 'int':
        return FieldInputType.int;
      case 'double':
        return FieldInputType.double;
      case 'date':
        return FieldInputType.date;
      case 'datetime':
        return FieldInputType.datetime;
      case 'time':
        return FieldInputType.time;
      case 'select':
        return FieldInputType.select;
      case 'multiSelect':
        return FieldInputType.multiSelect;
      case 'radio':
        return FieldInputType.radio;
      case 'password':
        return FieldInputType.password;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "FieldInputType"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
