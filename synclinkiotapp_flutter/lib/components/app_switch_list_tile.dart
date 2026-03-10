import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:synclinkiotapp_flutter/common/providers/app_data_provider.dart';

class AppSwitchListTile extends ConsumerWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final String fieldKey; // 用於 Riverpod 的唯一標識
  final Color? iconColor;
  final bool initialValue;
  final Function(bool)? onAfterChanged; // 切換後的額外回調 (可選)

  const AppSwitchListTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.fieldKey,
    this.iconColor,
    this.onAfterChanged, 
    required this.initialValue,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 1. 監聽 Riverpod 中的 bool 狀態
    final dynamic currentValue = ref.watch(appEditListTileProvider(fieldKey));
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return SwitchListTile(
      secondary: Icon(icon, color: iconColor?? colorScheme.primary),
      title: Text(title),
      subtitle: Text(subtitle),
      value: currentValue ?? initialValue,
      onChanged: (newValue) {
        // 2. 更新 Riverpod 狀態
        ref.read(appEditListTileProvider(fieldKey).notifier).state = newValue;
        // 3. 執行額外邏輯 (例如震動或打 API)
        if (onAfterChanged != null) onAfterChanged!(newValue);
      },
    );
  }
}

