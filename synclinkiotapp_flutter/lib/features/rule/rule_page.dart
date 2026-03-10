import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/common/models/transmit_data_model.dart';
import 'package:synclinkiotapp_flutter/common/nav/goto_page.dart';
import 'package:synclinkiotapp_flutter/common/providers/router_provider.dart';
import 'package:synclinkiotapp_flutter/features/rule/rule_provider.dart';
import 'package:synclinkiotapp_flutter/main.dart';

class RulePage extends ConsumerWidget {
  const RulePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    // 定義 Tab 的順序，確保與 TabBarView 一致
    const tabs = [
      (RuleType.sensorTrigger, 'Sensor Trigger', Icons.sensors_rounded),
      (RuleType.timer, 'Timer', Icons.timer_outlined),
      (RuleType.schedule, 'Schedule', Icons.calendar_today_rounded),
      (RuleType.manualTask, 'Manual Task', Icons.touch_app_rounded),
    ];

    return DefaultTabController(
      length: tabs.length,
      
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Rule Management'),
          actions: [
            IconButton(
              onPressed: () => AppNav.pushNamed(context, AppRoutes.addRule),
              icon: const Icon(Icons.add_rounded),
            ),
          ],
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: tabs.map((t) => Tab(text: t.$2)).toList(),
          ),
        ),
        body: TabBarView(
          // physics: const NeverScrollableScrollPhysics(),
          // physics: const BouncingScrollPhysics(),
          
          children: tabs.map((t) {
            final type = t.$1;
            final icon = t.$3;
            final asyncRules = ref.watch(filteredRulesProvider(type));

            return asyncRules.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) =>
                  Center(child: Text('載入失敗: $e')),
              data: (rules) => _RuleListView(
                rules: rules,
                icon: icon,
                subtitleBuilder: (rule) => _buildSubtitle(type, rule),
                onToggle: (id, val) => _onToggleRule(ref, id, val),
                onDelete: (rule) => _onDeleteRule(context, ref, rule),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  // 根據類型決定副標題內容
// 根據類型決定副標題內容
  String _buildSubtitle(RuleType type, AutomationRule rule) {
    switch (type) {
      case RuleType.sensorTrigger:
        final sensor = rule.sensorTrigger?.sensorOptions; // 如果這不是 List
        if (sensor != null) {
          return '設備: ${sensor.displayName} - ${sensor.featureLabel ?? ''}';
        }
        return '設備: 未設定';
      case RuleType.timer:
        return '時長: ${rule.timer?.duration ?? 0} 秒';
      
      case RuleType.schedule:
        // 🔍 加入 ?.map 與對 weekend 的空檢查
        final days = rule.schedule?.weekendOptions?.map((w) => w.weekend?.label ?? '').join(', ') ?? '';
        return '排程: ${days.isEmpty ? '未設定' : days}';
      
      case RuleType.manualTask:
        final actuators = rule.manualTask?.relayOptions?.map((a) => '${a.displayName} - ${a.featureLabel}').join(', ') ?? '';
        return '執行: ${actuators.isEmpty ? '未設定' : actuators}';
    }
  }
}



class _RuleListView extends ConsumerStatefulWidget {
  final List<AutomationRule> rules;
  final IconData icon;
  final String Function(AutomationRule) subtitleBuilder;
  final Function(int id, bool val) onToggle;
  final Future<void> Function(AutomationRule rule) onDelete;

  const _RuleListView({
    required this.rules,
    required this.icon,
    required this.subtitleBuilder,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  ConsumerState<_RuleListView> createState() => _RuleListViewState();
}

class _RuleListViewState extends ConsumerState<_RuleListView> {
  final Set<int> _deletedIds = {};

  @override
  Widget build(BuildContext context) {
    final displayedRules = widget.rules
        .where((r) => r.id != null && !_deletedIds.contains(r.id))
        .toList();

    if (displayedRules.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(widget.icon, size: 64, color: Colors.grey.withOpacity(0.3)),
            const SizedBox(height: 16),
            const Text('暫無相關規則', style: TextStyle(color: Colors.grey)),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: displayedRules.length,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      itemBuilder: (context, index) {
        final rule = displayedRules[index];
        return Dismissible(
          key: ValueKey<int>(rule.id!),
          direction: DismissDirection.endToStart,
          background: Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.error,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.delete_rounded, color: Colors.white, size: 28),
          ),
          confirmDismiss: (direction) async {
            final confirmed = await showDialog<bool>(
              context: context,
              builder: (ctx) => AlertDialog(
                title: const Text('確認刪除'),
                content: Text('確定要刪除「${rule.displayName}」嗎？此操作無法復原。'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(ctx).pop(false),
                    child: const Text('取消'),
                  ),
                  FilledButton(
                    onPressed: () => Navigator.of(ctx).pop(true),
                    style: FilledButton.styleFrom(
                      backgroundColor: Theme.of(ctx).colorScheme.error,
                    ),
                    child: const Text('刪除'),
                  ),
                ],
              ),
            );
            return confirmed ?? false;
          },
          onDismissed: (_) {
            setState(() => _deletedIds.add(rule.id!));
            widget.onDelete(rule);
          },
          child: Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: rule.enabled
                    ? Theme.of(context).colorScheme.primaryContainer
                    : Colors.grey.shade200,
                child: Icon(widget.icon, color: rule.enabled ? Colors.blue : Colors.grey),
              ),
              title: Text(rule.displayName, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(widget.subtitleBuilder(rule)),
              trailing: Switch(
                value: rule.enabled,
                onChanged: (val) => widget.onToggle(rule.id!, val),
              ),
              onTap: () {
                navigateToRulePage(context, rule.tag, rule: rule);
              },
            ),
          ),
        );
      },
    );
  }
}



Future<void> _onToggleRule(WidgetRef ref, int id, bool enabled) async {
  try {
    await client.rule.toggleRule(id, enabled);
    ref.invalidate(ruleListProvider);
  } catch (e) {
    debugPrint('toggleRule 失敗: $e');
  }
}

Future<void> _onDeleteRule(BuildContext context, WidgetRef ref, AutomationRule rule) async {
  try {
    await client.rule.deleteRule(rule.id!);
    ref.invalidate(ruleListProvider);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('已刪除「${rule.displayName}」'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  } catch (e) {
    debugPrint('deleteRule 失敗: $e');
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('刪除失敗: $e'),
          backgroundColor: Theme.of(context).colorScheme.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }
}

void navigateToRulePage(BuildContext context, RuleType tag, {AutomationRule? rule}) {
    final routeMap = {
      RuleType.sensorTrigger: AppRoutes.ruleSensorTrigger,
      RuleType.timer: AppRoutes.ruleTimer,
      RuleType.schedule: AppRoutes.ruleSchedules,
      RuleType.manualTask: AppRoutes.ruleManualTask,
    };

    final targetRoute = routeMap[tag];
    if (targetRoute == null) return;

    // 判斷模式：如果有傳 rule 就是編輯，否則就是新增
    final mode = (rule != null) ? OperationMode.uiEdit : OperationMode.uiCreate;
    print('------Start Navigate To Rule Page -----');
    print('mode: $mode'); // uiCreate, uiEdit, uiDetail
    print('rule: ${rule?.toJson()}');
    print('------ End Navigate To Rule Page -----');


    AppNav.pushNamed(
      context, 
      targetRoute, 
      args: TransmitArgsModel(
        operationMode: mode,
        // 如果是編輯模式才放 'rule'，新增模式則放 null 或空的 Map
        args: rule != null ? {'rule': rule} : {},
      ),
    );
  }