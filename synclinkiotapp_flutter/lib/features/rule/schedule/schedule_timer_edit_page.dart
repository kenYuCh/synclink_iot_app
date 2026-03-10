import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/common/forms/app_form_reader.dart';
import 'package:synclinkiotapp_flutter/components/app_edit_list_tile.dart';
import 'package:synclinkiotapp_flutter/common/utils/snackbar_utils.dart';
import 'package:synclinkiotapp_flutter/components/app_radio_select_title.dart';
import 'package:synclinkiotapp_flutter/components/app_switch_list_tile.dart';
import 'package:synclinkiotapp_flutter/features/rule/schedule/constants.dart';

class ScheduleTimerEditArgsKeys {
  static const String option = 'option';
}

class ScheduleTimerEditPage extends ConsumerWidget {
  final ScheduleTimer timer;
  const ScheduleTimerEditPage({super.key, required this.timer});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tempKey = "temp_${timer.weekend?.op.name ?? 'timer'}";
    return Scaffold(
      appBar: AppBar(
        title: Text('${timer.weekend?.label ?? '設定'} 詳細參數'),
        actions: [
          TextButton(
            onPressed: () {
              final form = AppFormReader(ref);

              // 使用統一的 fullKey 讀取
              final startTime = form.text(ScheduleTimerEditKey.fullKey(tempKey, ScheduleTimerEditKey.startTime), defaultValue: timer.startTime ?? '');
              final stopTime = form.text(ScheduleTimerEditKey.fullKey(tempKey, ScheduleTimerEditKey.stopTime), defaultValue: timer.stopTime ?? '');
              final duration = form.integer(ScheduleTimerEditKey.fullKey(tempKey, ScheduleTimerEditKey.duration), defaultValue: timer.duration ?? 0);
              final interval = form.integer(ScheduleTimerEditKey.fullKey(tempKey, ScheduleTimerEditKey.interval), defaultValue: timer.interval ?? 0);
              final enabled = form.boolean(ScheduleTimerEditKey.fullKey(tempKey, ScheduleTimerEditKey.enabled), defaultValue: timer.enabled);
              final mode = form.integer(ScheduleTimerEditKey.fullKey(tempKey, ScheduleTimerEditKey.mode), defaultValue: timer.mode ?? -1);
              final frequency = form.integer(ScheduleTimerEditKey.fullKey(tempKey, ScheduleTimerEditKey.frequency), defaultValue: timer.frequency ?? 0);

              final updatedTimer = ScheduleTimer(
                weekend: timer.weekend,
                startTime: startTime,
                stopTime: stopTime,
                duration: duration,
                interval: interval,
                enabled: enabled,
                mode: mode,
                frequency: frequency,
              );

              // ⚠️ 修正：驗證時間也必須傳入 fullKey，否則它會去讀空值
              final timeError = form.validateTimeRange(
                ScheduleTimerEditKey.fullKey(tempKey, ScheduleTimerEditKey.startTime),
                ScheduleTimerEditKey.fullKey(tempKey, ScheduleTimerEditKey.stopTime),
              );

              if (timeError != null) {
                showError(context, timeError);
                return;
              }

              Navigator.pop(context, updatedTimer);
            },
            child: const Text('儲存', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
      body: ListView(
        children: [
          AppSwitchListTile(
            title: '啟用此時段',
            // 💡 這裡也建議改用 fullKey 避免手寫打錯
            fieldKey: ScheduleTimerEditKey.fullKey(tempKey, ScheduleTimerEditKey.enabled),
            initialValue: timer.enabled,
            subtitle: '啟用此時段',
            icon: Icons.toggle_on_rounded,
          ),
          const Divider(),
          Row(
            children: [
              Expanded(
                child: AppEditListTile(
                  title: '開始時間',
                  fieldKey: ScheduleTimerEditKey.fullKey(tempKey, ScheduleTimerEditKey.startTime),
                  fieldInputType: FieldInputType.time,
                  initialValue: timer.startTime,
                  icon: Icons.access_time_rounded,
                ),
              ),
              Expanded(
                child: AppEditListTile(
                  title: '結束時間',
                  fieldKey: ScheduleTimerEditKey.fullKey(tempKey, ScheduleTimerEditKey.stopTime),
                  fieldInputType: FieldInputType.time,
                  initialValue: timer.stopTime,
                  icon: Icons.access_time_rounded,
                ),
              ),
            ],
          ),
          AppEditListTile(
            title: '持續時間 (sec)',
            fieldKey: ScheduleTimerEditKey.fullKey(tempKey, ScheduleTimerEditKey.duration),
            fieldInputType: FieldInputType.int,
            initialValue: timer.duration?.toString() ?? '0',
            icon: Icons.timer_outlined,
          ),
          AppEditListTile(
            title: '間隔時間 (sec)',
            fieldKey: ScheduleTimerEditKey.fullKey(tempKey, ScheduleTimerEditKey.interval),
            fieldInputType: FieldInputType.int,
            initialValue: timer.interval?.toString() ?? '0',
            icon: Icons.timer_outlined,
          ),
          AppRadioTile<int>(
            title: '特殊模式',
            fieldKey: ScheduleTimerEditKey.fullKey(tempKey, ScheduleTimerEditKey.mode),
            options: [RelayMode.normal.index, RelayMode.schedule.index, RelayMode.timer.index, RelayMode.trigger.index],
            initialValue: timer.mode ?? 0,
            labelMapper: (mode) {
              switch (mode) {
                case 0: return '一般模式 (Normal)';
                case 1:return '排程模式 (Schedule)';
                case 2: return '定時模式 (Timer)';
                case 3: return '觸發模式 (Trigger)';
                default: return '未設定';
              }
            },
            itemKey: (modeId){
              return modeId;
            },
            icon: Icons.control_point,
          ),
          AppEditListTile(
            title: '頻率',
            fieldKey: ScheduleTimerEditKey.fullKey(tempKey, ScheduleTimerEditKey.frequency),
            fieldInputType: FieldInputType.int,
            initialValue: timer.frequency?.toString() ?? '0',
            icon: Icons.repeat,
          ),
        ],
      ),
    );
  }
}