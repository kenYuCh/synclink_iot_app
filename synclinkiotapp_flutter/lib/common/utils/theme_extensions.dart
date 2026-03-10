

// 定義擴充 (通常放在 utils/extensions.dart)
import 'package:flutter/material.dart';

extension ContextThemeX on BuildContext {
  TextTheme get tt => Theme.of(this).textTheme;
  ColorScheme get cs => Theme.of(this).colorScheme;
  ThemeData get theme => Theme.of(this);
}

// 在 Page 使用時：
@override
Widget build(BuildContext context) {
  return Text(
    '未命名',
    style: context.tt.titleLarge, // 💡 變得很簡短！
  );
}
