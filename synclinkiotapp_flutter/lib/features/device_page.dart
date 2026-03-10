import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/common/models/transmit_data_model.dart';
import 'package:synclinkiotapp_flutter/common/providers/router_provider.dart';
import 'package:synclinkiotapp_flutter/common/nav/goto_page.dart';
import 'package:synclinkiotapp_flutter/common/utils/theme_extensions.dart';
import 'package:synclinkiotapp_flutter/features/device/device_lastest_value_provider.dart';
import 'package:synclinkiotapp_flutter/features/device/device_provider.dart';
import 'package:synclinkiotapp_flutter/main.dart';
import 'package:synclinkiotapp_flutter/stream/user_stream_provider.dart';

class DevicePage extends ConsumerWidget {
  const DevicePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allDevices = ref.watch(filteredDevicesProvider);
    final actuatorDevices = allDevices.where((device) {
      return device.features
          .any((f) => f?.featureType == DeviceFeatureType.actuator);
    }).toList();

    final liveTelemetry = ref.watch(liveTelemetryProvider);
    final activePointsLastestValue = ref.watch(activePointProvider);

    TextEditingController editControl = TextEditingController(text: "");
    return Scaffold(
        appBar: AppBar(
          title: const Text('Device'),
          actions: [
            AppNav.pushNamedBtn(
                context, AppRoutes.deviceRegister, Icons.add_link),
            AppNav.pushNamedBtn(context, AppRoutes.addRule, Icons.rule_rounded,
                args: TransmitArgsModel(
                  operationMode: OperationMode.uiCreate,
                  args: {
                    'deviceName': 'deviceName',
                    'metric': 'metric',
                  },
                )),
          ],
          bottom: PreferredSize(
              preferredSize: Size(200, 80),
              child: TextFormField(
                controller: editControl,
                onEditingComplete: () async {
                  print("object: ${editControl.text}");
                  await client.geminiAi.generateGeminiText(editControl.text);
                },
                
              )),
        ),


        body: ListView.builder(
          itemCount: actuatorDevices.length, // 🚩 記得加上 itemCount
          itemBuilder: (context, index) {
            //
            final item = actuatorDevices[index];

            final features = item.features.where((t) {
              return t?.featureType == DeviceFeatureType.actuator;
            }); // 假設這是一個 List ...

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 設備名稱標題
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("${item.displayName} / ${item.sn}",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                          fontSize:
                              context.theme.textTheme.labelMedium!.fontSize)),
                ),
                // 遍歷該設備的所有功能
                ...features.map((f) {
                  final states =
                      activePointsLastestValue[f!.name]?.lastValue ?? '--';
                  final displayState = states.contains("0") ? "OFF" : "ON";
                  return ListTile(
                    leading: const Icon(Icons.settings_input_component),
                    title: Text(f.name,
                        style: TextStyle(
                            fontSize: context.theme.textTheme.labelSmall!
                                .fontSize)), // 假設 feature 有 name 屬性
                    subtitle: Text("$displayState ${f.unit}",
                        style: TextStyle(
                            fontSize:
                                context.theme.textTheme.labelLarge!.fontSize)),
                    trailing: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min, // 🚩 關鍵：只佔用最小空間
                      children: [
                        // IconButton(
                        //   onPressed: () {
                        //     // 處理點擊邏輯
                        //     // ...
                        //   },
                        //   icon: displayState.contains("OFF")
                        //       ? const Icon(
                        //           Icons.play_arrow,
                        //         )
                        //       : const Icon(
                        //           Icons.stop,
                        //         ),
                        // ),
                        SizedBox(
                          width: 20,
                        ),
                        IconButton(
                            onPressed: () {
                              //...
                            },
                            icon: Icon(Icons.settings))
                      ],
                    ),
                  );
                }),
                const Divider(), // 分隔線
              ],
            );
          },
        ));
  }
}
