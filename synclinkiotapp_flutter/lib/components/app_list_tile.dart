import 'package:flutter/material.dart';

class AppListTile extends StatelessWidget {
  final IconData? icon;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;
  final Widget? trailing;
  final Color? iconColor;

  const AppListTile({
    super.key,
    this.icon,
    required this.title,
    this.subtitle,
    this.onTap,
    this.trailing,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: icon != null
          ? Icon(
              icon,
              color: iconColor ?? colorScheme.primary,
              size: 22,
            )
          : null,
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
      // 這裡 subtitle 會隨 Provider 更新而重新建構
      subtitle: subtitle != null
          ? Text(
              subtitle!,
              style: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 16),
            )
          : null,
      trailing: trailing ??
          Icon(
            Icons.chevron_right_rounded,
            color: colorScheme.outline,
          ),
      onTap: onTap, // 簡化 onTap 調用
      
    );
  }
}
