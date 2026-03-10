

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/common/models/transmit_data_model.dart';
import 'package:synclinkiotapp_flutter/common/providers/router_provider.dart';
import 'package:synclinkiotapp_flutter/components/app_list_tile.dart';

// add page 要用 pushNamed
class AddRulePage extends StatelessWidget {
  const AddRulePage({super.key});
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Rule'),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        children: [
          Text('規則類型', style: TextStyle(fontWeight: FontWeight.w800, fontSize: theme.titleLarge?.fontSize)),
          const SizedBox(height: 8),
          AppListTile(
            icon: Icons.sensors_rounded,
            title: 'Sensor Trigger',
            subtitle: '設定測量點 Above/Under 門檻 → 控制致動器',
            iconColor: theme.titleSmall?.color,
            onTap: () => context.pushNamed(AppRoutes.ruleSensorTrigger, extra: TransmitArgsModel(operationMode: OperationMode.uiCreate, args: {})),
          ),
          AppListTile(
            icon: Icons.timer_rounded,
            title: 'Timer',
            subtitle: '每天固定時段運行（Start/End + Duration）',
            iconColor: theme.titleSmall?.color,
            onTap: () => context.pushNamed(AppRoutes.ruleTimer),
          ),
          AppListTile(
            icon: Icons.event_repeat_rounded,
            title: 'Schedules',
            subtitle: '選星期 + Start/End（週期排程）',
            iconColor: theme.titleSmall?.color,
            onTap: () => context.pushNamed(AppRoutes.ruleSchedules),
          ),
          AppListTile(
            icon: Icons.play_circle_outline_rounded,
            title: 'Manual Task',
            subtitle: '指定時間運行（Rules > Task 可快速 Play/Stop）',
            iconColor: theme.titleSmall?.color,
            onTap: () => context.pushNamed(AppRoutes.ruleManualTask),
          ),
        ],
      ),
    );
  }
}



