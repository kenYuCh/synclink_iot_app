// 1. 從資料庫獲取語言清單 (模擬非同步操作)
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/main.dart';


// 編輯時會使用到。動態的存取 Provider，可存取任意型態值，搭配key，尋找對應的資料。使用務必比要確認資料型態，Model已搭配泛型設計。
final appEditListTileProvider =
    StateProvider.autoDispose.family<dynamic, String>((ref, key) => null);
// 多選選項。存放多選選項的資料。可存取任意型態值，搭配key，尋找對應的資料。
final appMultiSelectionProvider =
    StateProvider.autoDispose.family<Set<dynamic>?, String>((ref, key) => null);



// Simulator Data fomr Languages
final languageOptionsProvider = FutureProvider<List<String>>((ref) async {
  // 這裡換成你的資料庫查詢語句，例如：return await db.getLanguages();
  await Future.delayed(const Duration(seconds: 1)); // 模擬網路/資料庫延遲
  return ['繁體中文', 'English', '日本語', '한국어', 'Français'];
});



final appProductsProvider = FutureProvider<List<Product>>((ref) async {
  final result = await client.adminProduct.getAllProducts();
  if(result.isNotEmpty) {
    return result;
  }
  return [];
});


final appDataDefaultTestProvider = FutureProvider<void>((ref) async {
  try {
    final features = [
      DeviceFeatureName(
        name: 'water_temp',
        unit: '°C',
        type: 'float',
        label: 'Water Temp',
        featureType: DeviceFeatureType.sense,
      ),
      DeviceFeatureName(
        name: 'air_temp',
        unit: '°C',
        type: 'float',
        label: 'Air Temp',
        featureType: DeviceFeatureType.sense,
      ),
      DeviceFeatureName(
        name: 'air_humidity',
        unit: '%',
        type: 'float',
        label: 'Air Humidity',
        featureType: DeviceFeatureType.sense,
      ),
      DeviceFeatureName(
        name: 'light',
        unit: 'lux',
        type: 'float',
        label: 'Light',
        featureType: DeviceFeatureType.sense,
      ),
      DeviceFeatureName(
        name: 'sound',
        unit: 'dB',
        type: 'int',
        label: 'Sound',
        featureType: DeviceFeatureType.sense,
      ),
      DeviceFeatureName(
        name: 'air_quality',
        unit: 'ppm',
        type: 'float',
        label: 'Air Quality',
        featureType: DeviceFeatureType.sense,
      ),
      DeviceFeatureName(
        name: 'air_co2',
        unit: 'ppm',
        type: 'int',
        label: 'Air CO2',
        featureType: DeviceFeatureType.sense,
      ),
      DeviceFeatureName(
        name: 'water_co2',
        unit: 'mg/L',
        type: 'float',
        label: 'Water CO2',
        featureType: DeviceFeatureType.sense,
      ),
      DeviceFeatureName(
        name: 'ph',
        unit: 'pH',
        type: 'float',
        label: 'pH',
        featureType: DeviceFeatureType.sense,
      ),
      DeviceFeatureName(
        name: 'ec',
        unit: 'mS/cm',
        type: 'float',
        label: 'EC',
        featureType: DeviceFeatureType.sense,
      ),
      DeviceFeatureName(
        name: 'water_level',
        unit: 'cm',
        type: 'float',
        label: 'Water Level',
        featureType: DeviceFeatureType.sense,
      ),
      // ---------------------------------------------------
      DeviceFeatureName(
        name: 'mode',
        unit: 'mode',
        type: 'int', // 
        label: 'Mode',
        featureType: DeviceFeatureType.params,
      ),
      DeviceFeatureName(
        name: 'start_time',
        unit: 'hh:ss',
        type: 'time',
        label: 'Start Time',
        featureType: DeviceFeatureType.params,
      ),
      DeviceFeatureName(
        name: 'stop_time',
        unit: 'hh:ss',
        type: 'time',
        label: 'Stop Time',
        featureType: DeviceFeatureType.params,
      ),
      DeviceFeatureName(
        name: 'duration',
        unit: 'seconds',
        type: 'int',
        label: 'Duration',
        featureType: DeviceFeatureType.params,
      ),
      DeviceFeatureName(
        name: 'interval',
        unit: 'seconds',
        type: 'int',
        label: 'Interval',
        featureType: DeviceFeatureType.params,
      ),
      DeviceFeatureName(
        name: 'Frequency',
        unit: 'times',
        type: 'int',
        label: 'Frequency',
        featureType: DeviceFeatureType.params,
      ),
      DeviceFeatureName(
        name: 'enabled',
        unit: 'bool',
        type: 'bool',
        label: 'Enabled',
        featureType: DeviceFeatureType.params,
      ),
      DeviceFeatureName(
        name: 'switch_state',
        unit: 'state',
        type: 'int',
        label: 'Switch State',
        featureType: DeviceFeatureType.actuator,
      ),
      // ...
      DeviceFeatureName(
        name: 'relay_status',
        unit: 'state',
        type: 'int',
        label: 'Relay Status',
        featureType: DeviceFeatureType.actuator,
      ),
      DeviceFeatureName(
        name: 'relay1_state',
        unit: 'state',
        type: 'int',
        label: 'Relay1 State',
        featureType: DeviceFeatureType.actuator,
      ),
      DeviceFeatureName(
        name: 'relay2_state',
        unit: 'state',
        type: 'int',
        label: 'Relay2 State',
        featureType: DeviceFeatureType.actuator,
      ),
      DeviceFeatureName(
        name: 'relay3_state',
        unit: 'state',
        type: 'int',
        label: 'Relay3 State',
        featureType: DeviceFeatureType.actuator,
      ),
      DeviceFeatureName(
        name: 'relay4_state',
        unit: 'state',
        type: 'int',
        label: 'Relay4 State',
        featureType: DeviceFeatureType.actuator,
      ),
      
    ];
    for(var feature in features) {
      final result = await client.deviceFeatureName.create(feature);
      if(result != null) {
        print("feature created: ${result.toJson().toString()}");
      } else {
        print("feature creation failed");
      }
    }

    final waterTemp = await client.deviceFeatureName.getByName('water_temp');
    final airTemp = await client.deviceFeatureName.getByName('air_temp');
    final airHumidity = await client.deviceFeatureName.getByName('air_humidity');
    final airCo2 = await client.deviceFeatureName.getByName('air_co2');
    final waterCo2 = await client.deviceFeatureName.getByName('water_co2');
    final light = await client.deviceFeatureName.getByName('light');
    final relay1 = await client.deviceFeatureName.getByName('relay1_state');
    final relay2 = await client.deviceFeatureName.getByName('relay2_state');
    final relay3 = await client.deviceFeatureName.getByName('relay3_state');
    final relay4 = await client.deviceFeatureName.getByName('relay4_state');
    // final water_level = await client.deviceFeatureName.getByName('water_level');
    // final mode = await client.deviceFeatureName.getByName('mode');
    // final start_time = await client.deviceFeatureName.getByName('start_time');
    // final stop_time = await client.deviceFeatureName.getByName('stop_time');
    // final duration = await client.deviceFeatureName.getByName('duration');

    final products = [
      Product(
        model: 'TH-001',
        name: '三合一氣溫濕度感測器',
        description: '三合一氣溫濕度感測器',
        iconUrl: 'https://example.com/icon1.png',
        defaultFeatures: [airTemp!, airHumidity!, airCo2!],
      ),
      Product(
        model: 'TH-002',
        name: 'CO2探棒',
        description: 'Rs485 CO2探棒',
        iconUrl: 'https://example.com/icon1.png',
        defaultFeatures: [waterCo2!, waterTemp!],
      ),
      Product(
        model: 'TH-003',
        name: '光照感測器',
        description: '光照感測器',
        iconUrl: 'https://example.com/icon1.png',
        defaultFeatures: [light!],
      ),
      Product(
        model: 'TH-004',
        name: '4迴路繼電器控制器',
        description: '4迴路繼電器控制器',
        iconUrl: 'https://example.com/icon1.png',
        defaultFeatures: [relay1!, relay2!, relay3!, relay4!],
      )
    ];
    for(var product in products) {
      final result = await client.adminProduct.createProduct(product);
      if(result != null) {
        print("product created: ${result.toJson().toString()}");
      } else {
        print("product creation failed");
      }
    }

    // await client.adminProduct.deleteProduct(1);


    // // 創建設備
    // final product = await client.adminProduct.getAllProducts();
    // if(product != null && product.isNotEmpty) {
    //   for (var p in product) {
    //     final device = await client.device.create(Device(
    //       displayName: p.name ?? '未知設備',
    //       sn: 'SN00${p.id}',
    //       authUserId: client.auth.authInfo!.authUserId,
    //       parentDeviceId: null,  
    //       product: p.id!,
    //       group: null,
    //       area: null,
    //       features: p.defaultFeatures!=null ? List.from(p.defaultFeatures!):[]
    //     ));
    //     print(device?.toJson().toString());
    //     // ...
    //     print("..............");
    //   }
    // }
  } catch (_) {
    return;
  }
});
