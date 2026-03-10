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

enum OperationMode implements _i1.SerializableModel {
  uiCreate,
  uiEdit,
  uiDetail,
  uiList,
  uiSearch,
  dbInsert,
  dbUpdate,
  dbDelete,
  dbFetch,
  dbQuery,
  dbExport,
  dbImport,
  sysNotifyEmail,
  sysNotifyPush,
  sysNotifySms,
  sysLogInfo,
  sysLogWarning,
  sysLogError,
  sysAudit;

  static OperationMode fromJson(String name) {
    switch (name) {
      case 'uiCreate':
        return OperationMode.uiCreate;
      case 'uiEdit':
        return OperationMode.uiEdit;
      case 'uiDetail':
        return OperationMode.uiDetail;
      case 'uiList':
        return OperationMode.uiList;
      case 'uiSearch':
        return OperationMode.uiSearch;
      case 'dbInsert':
        return OperationMode.dbInsert;
      case 'dbUpdate':
        return OperationMode.dbUpdate;
      case 'dbDelete':
        return OperationMode.dbDelete;
      case 'dbFetch':
        return OperationMode.dbFetch;
      case 'dbQuery':
        return OperationMode.dbQuery;
      case 'dbExport':
        return OperationMode.dbExport;
      case 'dbImport':
        return OperationMode.dbImport;
      case 'sysNotifyEmail':
        return OperationMode.sysNotifyEmail;
      case 'sysNotifyPush':
        return OperationMode.sysNotifyPush;
      case 'sysNotifySms':
        return OperationMode.sysNotifySms;
      case 'sysLogInfo':
        return OperationMode.sysLogInfo;
      case 'sysLogWarning':
        return OperationMode.sysLogWarning;
      case 'sysLogError':
        return OperationMode.sysLogError;
      case 'sysAudit':
        return OperationMode.sysAudit;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "OperationMode"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
