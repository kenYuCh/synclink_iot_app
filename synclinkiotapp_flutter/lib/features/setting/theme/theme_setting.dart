import 'package:flutter/material.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';

TextTheme buildTextTheme(TextTheme base, ThemeModel theme) {
  return base.copyWith(
    // 根據 themeState.fontSize 動態調整
    // 你可以根據比例縮放，例如：標題 = 基準 + 4, 小字 = 基準 - 2
    displayLarge: base.displayLarge?.copyWith(fontSize: theme.fontSize + 16),
    titleLarge: base.titleLarge?.copyWith(fontSize: theme.fontSize + 4),
    bodyLarge: base.bodyLarge?.copyWith(fontSize: theme.fontSize + 2),
    bodyMedium: base.bodyMedium?.copyWith(fontSize: theme.fontSize.toDouble()),
    bodySmall: base.bodySmall?.copyWith(fontSize: theme.fontSize.toDouble() - 2),
    labelLarge: base.labelLarge?.copyWith(fontSize: theme.fontSize.toDouble()),
  ).apply(
    fontFamily: theme.fontFamily, // 同步解決你的 fontFamily 問題
  );
}