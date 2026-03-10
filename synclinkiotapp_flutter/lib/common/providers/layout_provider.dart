import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum LayoutType { mobile, tablet, desktop }


// 定義斷點數值
class Breakpoints {
  static const double tablet = 600;
  static const double desktop = 1024;
}


// 🎯 這是推薦的佈局 Provider 寫法
final layoutTypeProvider = Provider.family<LayoutType, BuildContext>((ref, context) {
  // 關鍵：使用 MediaQuery.of(context)
  // 這會讓當視窗大小改變時，所有 watch 這個 Provider 的 Widget 自動重繪
  final width = MediaQuery.of(context).size.width;
  if (width >= 1024) return LayoutType.desktop;
  if (width >= 600) return LayoutType.tablet;
  return LayoutType.mobile;
});

