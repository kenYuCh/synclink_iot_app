
import 'package:serverpod/serverpod.dart';
import 'package:synclinkiotapp_server/src/auth/authenticated_endpoint.dart';
import 'package:synclinkiotapp_server/src/generated/protocol.dart';
import 'package:synclinkiotapp_server/src/helper/timescaledb_repo.dart';

class DataEndpoint extends Endpoint {
  // Hub 批次上傳數據（僅處理已註冊設備）
  // Future<void> uploadHubData(Session session, String hubSn, List<Map<String, dynamic>> payload) async {
  //   // payload 格式範例: [{"sn": "SENSOR_01", "temp": 25, "humi": 60}]
  //   for (var item in payload) {
  //     final subSn = item['sn']?.toString();
  //     if (subSn == null || subSn.isEmpty) continue;

  //     // 僅已註冊設備可寫入數據
  //     final device = await Device.db.findFirstRow(
  //       session,
  //       where: (t) => t.sn.equals(subSn),
  //     );
  //     if (device == null) {
  //       session.log('uploadHubData: 略過未註冊設備 $subSn', level: LogLevel.info);
  //       continue;
  //     }

  //     // 1. 找出該子設備與其對應的所有「已付費」點
  //     var activePoints = await ActiveServicePoint.db.find(
  //       session,
  //       where: (t) => t.device.sn.equals(subSn) & t.isPaid.equals(true),
  //       include: ActiveServicePoint.include(feature: DeviceFeatureName.include()),
  //     );
    
  //     /*
  //     每處理一個測量點就執行一次 updateRow。如果數據量大（例如 100 個子設備同時上傳）：
  //     1. 資料庫壓力：頻繁的資料庫 IO 會降低效能。
  //     2. 交易（Transaction）：建議將整個 for 迴圈封裝在一個資料庫交易中，或者收集完所有要更新的 point 後，使用批量處理。
  //     */
  //     // 2. 只有在 ActiveServicePoint 表中有紀錄且 isPaid 為 true 的功能，才處理數據
  //     await session.db.transaction((transaction) async {
  //       for (var point in activePoints) {
  //         var key = point.feature!.name;
  //         if (key.isNotEmpty && item.containsKey(key)) {
  //           final valueStr = item[key].toString();
  //           point.lastValue = valueStr;
  //           point.updatedAt = DateTime.now();
  //           await ActiveServicePoint.db.updateRow(session, point, transaction: transaction);
  //           // 寫入 raw data 至 device_telemetry（歷史時序）
  //           await DeviceTelemetry.db.insertRow(
  //             session,
  //             DeviceTelemetry(
  //               deviceId: device.id,
  //               featureName: key,
  //               value: valueStr,
  //             ),
  //             transaction: transaction,
  //           );
  //         }
  //       }
  //     });
  //   }
  // }

  // /// 撈取指定設備在時間範圍內某功能的歷史遙測資料（如：三天內 temp）
  // /// 需登入，且僅能查詢自己擁有的設備。
  // Future<List<DeviceTelemetry>> getTelemetryRange(
  //   Session session, {
  //   required int deviceId,
  //   required String featureName,
  //   required DateTime startAt,
  //   required DateTime endAt,
  //   int limit = 10000,
  // }) async {
  //   final authUserId = session.currentAuthUserId;
  //   if (authUserId == null) throw Exception('需登入');
  //   final device = await Device.db.findById(session, deviceId);
  //   if (device == null) throw Exception('設備不存在');
  //   if (device.authUserId != authUserId) throw Exception('無權限查詢此設備');
  //   return DeviceTelemetry.db.find(
  //     session,
  //     where: (t) =>
  //         t.deviceId.equals(deviceId) &
  //         t.featureName.equals(featureName) &
  //         t.createdAt.between(startAt, endAt),
  //     orderBy: (t) => t.createdAt,
  //     limit: limit,
  //   );
  // }


  Future<List<DataFeature>?> getDataRange(Session session, String deviceSn, String? startTime, String? endTime) async {
    if(session.currentAuthUserId == null) return null;
    try {
      final repo = IotDataRepository(timedbPool);
      final result = await repo.findRange(
        startTime: startTime == null ? DateTime.now() : DateTime.parse(startTime),
        endTime: endTime == null ? DateTime.now() : DateTime.parse(endTime),
        deviceId: deviceSn,
      );
      return result;
    } catch (e) {
      rethrow;
    }
  }

  // ...
  
  Future<List<DataFeature>?> getDataHours(Session session, String deviceSn, int? hours) async {
    if(session.currentAuthUserId == null) return null;
    try {
      final repo = IotDataRepository(timedbPool);
      final eee = await repo.findLastHours(hours ?? 1, deviceId: deviceSn);
      return eee;
    } catch (e) {
      rethrow;
    }
  }
}