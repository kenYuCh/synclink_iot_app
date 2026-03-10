import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/common/models/transmit_data_model.dart';
import 'package:synclinkiotapp_flutter/common/providers/router_provider.dart';
import 'package:synclinkiotapp_flutter/common/ui_export.dart';
import 'package:synclinkiotapp_flutter/components/app_switch_list_tile.dart';
import 'package:synclinkiotapp_flutter/features/dashboard/group/device_assign_group_sheet.dart';
import 'package:synclinkiotapp_flutter/features/dashboard/group/group_area_invitation_sheet.dart';
import 'package:synclinkiotapp_flutter/features/dashboard/group/group_service.dart';
import 'package:synclinkiotapp_flutter/features/device/device_lastest_value_provider.dart';
import 'package:synclinkiotapp_flutter/features/device/device_provider.dart';
import 'package:synclinkiotapp_flutter/features/device/device_service.dart';
import 'package:synclinkiotapp_flutter/features/dashboard/group/group_provider.dart';
import 'package:synclinkiotapp_flutter/main.dart';
import 'package:synclinkiotapp_flutter/stream/user_stream_provider.dart';

/*
請建立一個 DashboardPage，顯示 Dashboard 頁面，包含以下內容：
此頁面為感測器數據顯示區。
顯示感測器數據，包含以下內容：
- 範例：temp 29.3 °C , humidity 50% , light 1000 lux
*/
class DashboardPage extends ConsumerStatefulWidget {
  const DashboardPage({super.key});

  @override
  ConsumerState<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends ConsumerState<DashboardPage> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initData();
  }

  Future<void> _initData() async {
    // 同步刷新所有資料
    await Future.wait([
      ref.read(deviceServiceProvider).refresh(),
      ref.read(groupServiceProvider).refresh(),
      // 如果 activePoint 有實作 init 或 refresh 也要呼叫
    ]);

    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    // 1. 監聽基礎資料
    final devicesData = ref.watch(filteredDevicesProvider); // get all device
    final groups = ref.watch(appGroupsProvider); // get all group
    final selectedTag =
        ref.watch(dashboardFilterTagProvider); // filter selected bar()
    // 2. 監聽數據 (即時與輪詢)
    final activePointsLastestValue =
        ref.watch(activePointProvider); // from API data point.
    final liveTelemetry =
        ref.watch(liveTelemetryProvider); // from Socket Stream

    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title:
            const Text("監控儀表板", style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(onPressed:() {
            ref.context.pushNamed(
              AppRoutes.aiPage
            );
          }, icon: Icon(Icons.radio_button_checked_rounded)),
          IconButton(
              onPressed: () {
                showGroupAreaInvitationSheet(context, ref);
              },
              icon: Icon(Icons.add)),
          IconButton(
            onPressed: () => _initData(),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Column(
        children: [
          // 1. 橫向篩選列
          _buildFilterBar(ref, groups, selectedTag),
          // 2. 設備清單
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: devicesData.length,
              itemBuilder: (context, index) {
                final device = devicesData[index]; // device in deviceList
                final activePoints = activePointsLastestValue; // active point.
                final liveData = liveTelemetry[device.sn] ?? {};
                // group in device
                final myGroup =
                    groups.firstWhere((e) => (e.id == device.groupId));
                // area in group
                final myArea = myGroup.areas
                    ?.firstWhere((area) => area.id == device.areaId);
                return _buildDeviceCard(
                    device, myGroup, myArea!, activePoints, liveData);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusDot(bool isOnline) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isOnline ? Colors.green[50] : Colors.grey[100],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          CircleAvatar(
              radius: 4,
              backgroundColor: isOnline ? Colors.green : Colors.grey),
          const SizedBox(width: 4),
          Text(isOnline ? 'ONLINE' : 'OFFLINE',
              style: TextStyle(
                  fontSize: 10,
                  color: isOnline ? Colors.green : Colors.grey,
                  fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildFilterBar(
      WidgetRef ref, List<Group> groups, String selectedTag) {
    return Container(
      height: 50,
      decoration: const BoxDecoration(color: Colors.white),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        // 🎯 使用 shrinkWrap: true 可以讓 ListView 根據內容調整，但在滾動視圖中通常不需要
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        itemCount: groups.length + 1,
        itemBuilder: (context, index) {
          // -------------------------------
          final bool isAll = index == 0;
          final String label = isAll ? "全部" : groups[index - 1].name;
          final String tag = isAll ? "all" : 'g_${groups[index - 1].id}';
          final bool isSelected = selectedTag == tag;
          // -------------------------------
          return Container(
            width: 100,
            // padding: EdgeInsets.symmetric(horizontal: 5.0),
            child: ChoiceChip(
              padding: EdgeInsets.zero,
              // showCheckmark: true,
              // materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              // labelPadding: const EdgeInsets.symmetric(horizontal: 5, vertical: 0),
              label: Text(
                label,
                // style: const TextStyle(),
                // softWrap: false,
              ),
              selected: isSelected,
              onSelected: (val) {
                if (val) {
                  ref.read(dashboardFilterTagProvider.notifier).state = tag;
                }
              },
              shape: StadiumBorder(
                side: BorderSide(
                  color: isSelected ? Colors.transparent : Colors.grey.shade300,
                ),
              ),
              selectedColor: Theme.of(context).colorScheme.primaryContainer,
            ),
          );
        },
      ),
    );
  }

  Widget _buildDeviceCard(
      Device device,
      Group myGroup,
      Area myArea,
      Map<String, ActiveServicePoint> activePoints,
      Map<String, String> liveData) {
    return Card(
      margin: const EdgeInsets.only(bottom: 5),
      clipBehavior: Clip.antiAlias, // 讓 ListTile 的背景色不超出圓角
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- 設備標題（第一層陣列資訊） ---
          ListTile(
            tileColor: Colors.blueGrey.withOpacity(0.05),
            leading: const Icon(Icons.developer_board),
            title: Row(
              children: [
                Text(
                  "${device.displayName ?? "未知設備"} ",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: context.theme.textTheme.labelSmall!.fontSize),
                ),
                _buildStatusDot(true)
              ],
            ),
            subtitle: Text(
              "SN: ${device.sn}",
              style: TextStyle(
                  fontSize: context.theme.textTheme.labelSmall!.fontSize),
            ),
            trailing: InkWell(
              onTap: () {
                showDeviceAssignGroupSheet(context, ref, device);
              },
              child: Container(
                padding: EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(107, 172, 181, 172),
                  borderRadius: BorderRadius.circular(3),
                ),
                child: Text("${myGroup.name}｜${myArea.name ?? "--"}"),
              ),
            ),
            onTap: () async {
              goDetailData(device);
            },
          ),
          // --- 設備功能（第二層陣列展開） ---
          Column(
            children: device.features.map((feature) {
              // 數據選取邏輯
              final String? apiVal =
                  activePoints["${device.id}_${feature!.id}"]?.lastValue;
              final String? liveVal = liveData[feature.name];
              final String displayValue = liveVal ?? apiVal ?? "--";
              
              final dbUpdateTime = formatTimeAgo(
                  activePoints["${device.id}_${feature.id}"]?.updatedAt.toString());
              String liveUpdateTs = formatTimeAgo(liveData['ts']).toString();
              
              final String finalTs = liveUpdateTs.contains("--") ? dbUpdateTime : liveUpdateTs;

              return getWidgetByFeature(ref,
                  feature, device, displayValue, finalTs);
            }).toList(),
          ),

          // 如果沒有功能時顯示提示
          if (device.features.isEmpty)
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text("此設備目前無提供監測功能", style: TextStyle(color: Colors.grey)),
            ),
        ],
      ),
    );
  }

  Widget getWidgetByFeature(WidgetRef ref, DeviceFeatureName feature, Device device,
      String displayValue, String updateTime) {
    switch (feature.featureType) {
      case DeviceFeatureType.sense:
        return ListTile(
          dense: true, // 縮減高度讓列表更緊湊
          leading: const Icon(Icons.sensors, size: 18),
          title: Text(feature.label ?? feature.name),
          subtitle: Text(updateTime),

          trailing: Text(
            "$displayValue ${feature.unit}",
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.blueAccent,
            ),
          ),
          onTap: () async {
            
          },
        );
      case DeviceFeatureType.actuator: {
        //
        final String loadingKey = "${device.id}_${feature.id}";
        final bool isSwitchedOn = displayValue == "1" || displayValue.toUpperCase() == "ON";
        final String labelValue = isSwitchedOn ? "ON" : "OFF";
        // 🎯 這裡只監聽狀態，不在此處清除 Loading
        final bool isLoading = ref.watch(featureLoadingProvider).contains(loadingKey);

        return ListTile(
          dense: true,
          leading: const Icon(Icons.sensors, size: 18),
          title: Text(feature.label ?? feature.name),
          subtitle: Text(updateTime),
          trailing: SizedBox(
            width: 150,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.spaceBetween, // 改為 end 視覺上較整齊
              children: [
                isLoading 
                  ? const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.blueAccent),
                      ),
                    )
                  : Switch(
                      value: isSwitchedOn, 
                      onChanged: (bool value) async {
                        // 1. 立即進入 Loading 狀態
                        ref.read(featureLoadingProvider.notifier).update((state) => {...state, loadingKey});
                        
                        try {
                          // 2. 執行控制指令 (不管 API 多快結束，都會往下跑)
                          await ref.read(deviceControlProvider).toggleActuator(
                            device,
                            feature,
                            jsonEncode({"ref_action": value ? "ON" : "OFF"}),
                          );

                          // 🎯 3. 務必延遲 2 秒：確保轉圈圈至少顯示 2 秒
                          await Future.delayed(const Duration(milliseconds: 1000));

                        } catch (e) {
                          debugPrint("控制失敗: $e");
                          // 發生錯誤時可選擇立刻關閉或也等一下再關閉
                        } finally {
                          // 4. 只有在 2 秒延遲結束後，才移除 Loading 狀態
                          ref.read(featureLoadingProvider.notifier).update(
                            (state) => state.where((id) => id != loadingKey).toSet()
                          );
                        }
                      },
                    ),
                const SizedBox(width: 8),
                Text(
                  "$labelValue ${feature.unit}",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueAccent,
                  ),
                ),
              ],
            ),
          ),
          onTap: isLoading ? null : () => goDetailData(device), // Loading 時禁用點擊
        );
      }

      case DeviceFeatureType.actuator_adjust:
        return ListTile(
          dense: true, // 縮減高度讓列表更緊湊
          leading: const Icon(Icons.sensors, size: 18),
          title: Text(feature.label ?? feature.name),
          subtitle: Text(updateTime),

          trailing: Text(
            "$displayValue ${feature.unit}",
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.blueAccent,
            ),
          ),
          onTap: () async {
             goDetailData(device);
          },
        );
      default:
        return Text("Unknow");
    }
  }


  // void goDetailData(Device? device, DeviceFeatureName? featureName) async {
  //   DateTime startTime = DateTime(2026, 1, 5, 8, 0, 0);
  //   DateTime endTime = DateTime(2026, 2, 25, 8, 0, 0);
  //   final dataList = await client.data.getDataRange(device!.sn, startTime.toString(), endTime.toString());
  //   // final dataList = await client.data.getDataHours(device.sn, 1);
  //   // print(dataList?.toJson());
  //   // ignore: use_build_context_synchronously
  //   ref.context.pushNamed(
  //     AppRoutes.dataMetricDetail,
  //     extra: TransmitArgsModel(
  //       args: {
  //         'device': device,
  //         'featureName': featureName,
  //         'dataList': dataList
  //       },
  //     ),
  //   );
  // }


  void goDetailData(Device? device) {
    ref.context.pushNamed(
      AppRoutes.dataMetricDetail,
      extra: TransmitArgsModel(
        args: {
          'device': device
        },
      ),
    );
  }
}
