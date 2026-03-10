// ignore: depend_on_referenced_packages
import 'dart:convert';
import 'package:postgres/postgres.dart' as pg;
import 'package:synclinkiotapp_server/src/generated/protocol.dart';

late pg.Pool timedbPool;

const String tableName = 'data_feature';

void initPool() {
  timedbPool = pg.Pool.withEndpoints(
    [
      pg.Endpoint(
        host: 'localhost',
        port: 5433,
        database: 'synclinkiotapp_timescaledb',
        username: 'postgres',
        password: 'qf-cts5ty_cq25Jtb2Oaev3XcDZPHISd',
      ),
    ],
    settings: pg.PoolSettings(
      maxConnectionCount: 100, // 允許同時有 20 個資料庫連線在跑
      sslMode: pg.SslMode.disable,
    ),
  );
}


void timescaledbInitializeTable() async {
  // 1. 建立基礎表格
  await timedbPool.execute(
    "CREATE TABLE IF NOT EXISTS $tableName ("
    "id SERIAL, "
    "time TIMESTAMPTZ NOT NULL, "
    "device_id VARCHAR(255), "
    "feature_value JSONB, " // 使用 JSONB 儲存 FeatureValue 物件
    "PRIMARY KEY (id, time)" 
    ");"
  );

  // 2. 轉換為超表 (Hypertable)
  await timedbPool.execute(
    "SELECT create_hypertable('$tableName', 'time', if_not_exists => TRUE);"
  );

  // 3. 建立複合索引 (針對設備與時間)
  await timedbPool.execute(
    "CREATE INDEX IF NOT EXISTS idx_${tableName}_device_time ON $tableName (device_id, time DESC);"
  );

  // 4. 建立 GIN 索引 (針對 JSONB 內容)
  // 這能讓你快速搜尋 feature_value 裡的特定 featureName
  await timedbPool.execute(
    "CREATE INDEX IF NOT EXISTS idx_${tableName}_feature_jsonb ON $tableName USING GIN (feature_value);"
  );
}

class IotDataRepository {
  final pg.Pool pool;
  IotDataRepository(this.pool);
  // --- Insert ---
  Future<void> insert(DataFeature data) async {
    final Map<String, String> flatMap = {};
    if (data.featureValue.isNotEmpty) {
      for (var f in data.featureValue) {
        if (f != null) {
          flatMap[f.name] = f.value;
        }
      }
    }
    // 2. 寫入資料庫
    await timedbPool.execute(
      "INSERT INTO $tableName (time, device_id, feature_value) VALUES (\$1, \$2, \$3)",
      parameters: [
        data.time,
        data.deviceId,
        jsonEncode(flatMap), // 傳入編碼後的 JSON 字串
      ],
    );
  }

  // 2. 修正後的 find 方法
  Future<List<DataFeature>> find({int limit = 100}) async {
    // 移除 r 標記以便解析 $tableName，並將 $1 轉義為 \$1
    final result = await pool.execute(
      "SELECT id, time, device_id, feature_value FROM $tableName ORDER BY time DESC LIMIT \$1",
      parameters: [limit],
    );

    return result.map((row) => _mapRowToDataFeature(row)).toList();
  }

  // --- Find By ID ---
  // --- Find By ID ---
  Future<DataFeature?> findById(int id) async {
    final result = await pool.execute(
      "SELECT id, time, device_id, feature_value FROM $tableName WHERE id = \$1",
      parameters: [id],
    );
    if (result.isEmpty) return null;
    return _mapRowToDataFeature(result.first);
  }

  // --- Update ---
  Future<void> update(DataFeature data) async {
    if (data.id == null) throw Exception('Update requires an ID');
    // 1. 準備扁平化的 JSONB 資料 (Key-Value 格式)
    final Map<String, String> flatMap = {};
    if (data.featureValue.isNotEmpty) {
      for (var f in data.featureValue) {
        if (f != null) {
          flatMap[f.name] = f.value;
        }
      }
    }
    // 2. 執行 SQL 更新
    // 注意：在 TimescaleDB 中，建議 WHERE 同時包含 id 與 time 以優化定位
    final result = await pool.execute(
      "UPDATE $tableName SET device_id = \$1, feature_value = feature_value || \$2::jsonb WHERE id = \$3",
      parameters: [
        data.deviceId,
        jsonEncode(flatMap), 
        data.id,
      ],
    );
    if (result.affectedRows == 0) {
      print("⚠️ 更新失敗：找不到 ID 為 ${data.id} 的資料");
    } else {
      print("✅ 成功更新 ID 為 ${data.id} 的 device_id 與 feature_value");
    }
  }

  // --- Delete ---
  Future<void> delete(int id) async {
    await pool.execute(
      r'DELETE FROM $tableName WHERE id = $1',
      parameters: [id],
    );
  }

  // --- Find Range ---
  Future<List<DataFeature>> findRange({
    required DateTime startTime,
    DateTime? endTime,
    String? deviceId,
  }) async {
    final actualEndTime = endTime ?? DateTime.now();
    String sql = "SELECT id, time, device_id, feature_value FROM $tableName WHERE time BETWEEN \$1 AND \$2";
    List<dynamic> params = [startTime, actualEndTime];

    if (deviceId != null) {
      sql += " AND device_id = \$3";
      params.add(deviceId);
    }

    sql += ' ORDER BY time ASC';

    final result = await pool.execute(sql, parameters: params);
    return result.map(_mapRowToDataFeature).toList();
  }

  // --- 快速搜尋：過去 N 小時 ---
  Future<List<DataFeature>> findLastHours(int hours, {String? deviceId}) async {
    final start = DateTime.now().subtract(Duration(hours: hours));
    return findRange(startTime: start, deviceId: deviceId);
  }


  // 1. 抽取共用的映射邏輯，讓 find 和 findById 都能用
  static DataFeature _mapRowToDataFeature(dynamic row) {
    final int? id = row[0] as int?;
    final DateTime time = row[1] as DateTime;
    final String? deviceId = row[2] as String?;
    
    // 解析 JSONB 欄位 (在 Dart 中會是 Map<String, dynamic>)
    final Map<String, dynamic> rawMap = row[3] as Map<String, dynamic>;

    // 將扁平 Map 轉回 List<FeatureValue>
    final List<FeatureValue> featureValues = rawMap.entries.map((entry) {
      return FeatureValue(
        name: entry.key,
        value: entry.value.toString(),
      );
    }).toList();

    return DataFeature(
      id: id,
      time: time,
      deviceId: deviceId,
      featureValue: featureValues,
    );
  }
}





void testTimescaledbInsert() async {
  final repo = IotDataRepository(timedbPool);
// 測試資料 A：傳統單一數值
  // await repo.insert(
  //   DataFeature(
  //     time: DateTime.now(),
  //     deviceId: 'device_001',
  //     featureValue: [
  //       FeatureValue(
  //         name: 'temp', 
  //         value: '29.3', // 純字串數值
  //       ),
  //       FeatureValue(
  //         name: 'humidity', 
  //         value: '50.3', // 純字串數值
  //       ),
  //       FeatureValue(
  //         name: 'pm25', 
  //         value: '12.5', // 純字串數值
  //       ),
  //     ],
  //   ),
  // );
  
  // final result = await repo.findLastHours(3, deviceId: 'device_001');
  // print(result.toJson());
  // final result2 = await repo.findRange(
  //   startTime: DateTime.now().subtract(Duration(hours: 3)),
  //   deviceId: 'device_001',
  // );
  // print(result2);

  // await repo.update(DataFeature(
  //   id: 2,
  //   deviceId: 'device_001',
  //   featureValue: [
  //     FeatureValue(name: 'temp', value: '29.3')
  //   ],
  // ));

  // final result = await repo.findById(2);
  // print(result?.toJson());
}
