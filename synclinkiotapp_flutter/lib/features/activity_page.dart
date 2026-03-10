import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:synclinkiotapp_flutter/features/activity/activity_provider.dart';

class ActivityPage extends ConsumerWidget {
  const ActivityPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(activityStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Activity'),
      ),
      body: items.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.history, size: 64, color: Colors.grey.shade400),
                  const SizedBox(height: 16),
                  Text(
                    '尚無 Rule 活動',
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'watchMyStream 將顯示 rule_trigger / rule_op',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: items.length,
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              itemBuilder: (context, i) {
                final item = items[i];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: item.type == 'rule_trigger'
                          ? Colors.orange.shade100
                          : Colors.blue.shade100,
                      child: Icon(
                        item.type == 'rule_trigger'
                            ? Icons.sensors_rounded
                            : Icons.play_circle_outline_rounded,
                        color: item.type == 'rule_trigger'
                            ? Colors.orange.shade700
                            : Colors.blue.shade700,
                      ),
                    ),
                    title: Text(
                      item.type == 'rule_trigger' ? 'Rule 測量點觸發' : 'Rule 操作',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      [if (item.sn != null) '設備: ${item.sn}', item.payloadJson ?? '']
                          .where((s) => s.isNotEmpty)
                          .join(' | '),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: Text(
                      _formatTs(item.ts),
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }

  String _formatTs(String ts) {
    try {
      final dt = DateTime.parse(ts);
      return '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
    } catch (_) {
      return ts;
    }
  }
}



