// 顯示錯誤訊息 (紅色底)
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

void showError(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: Theme.of(context).colorScheme.error,
      behavior: SnackBarBehavior.floating, // 讓它浮動起來比較好看
    ),
  );
}

// 顯示成功訊息 (綠色底)
void showSuccess(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: Colors.green,
      behavior: SnackBarBehavior.floating,
    ),
  );
}

void clearAllStates(WidgetRef ref, List<StateProviderFamily<Object?, String>> providers) {
  for (final provider in providers) {
    ref.invalidate(provider);
  }
}
