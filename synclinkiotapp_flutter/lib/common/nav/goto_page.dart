

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:synclinkiotapp_flutter/common/models/transmit_data_model.dart';

/*
功能,push / pushNamed,go / goNamed
結構,疊加（Stack）,替換路徑
傳值進去,✅ 可以 (extra),✅ 可以 (extra)
接值回來,✅ 支援 (await),❌ 不支援
場景,編輯頁、詳情頁、對話窗,登入跳轉、主頁切換

2. pushNamed (具名路由)
這是業界開發中大型專案最推薦的方式。
解耦：如果你哪天想把路徑從 /user/settings/profile 改成 /settings/me，你只需要改路由表。App 裡所有呼叫 pushNamed('profile_page') 的按鈕都不用改！
直觀：名字通常比路徑好記（例如 edit_user 比 /admin/users/edit/123 清楚

用法：傳入你在 GoRoute 中定義的 name。
*/
class AppNav {
  // --- 邏輯層：純導航動作 (可以用在任何 onPressed 裡) ---
  /// 壓入新頁面 (Stack)
  // static void push(BuildContext context, String name, {Object? extra}) {
  //   context.pushNamed(name, extra: extra);
  // }

  /// 替換當前路徑 (Go)
  static void go(BuildContext context, String name, {TransmitArgsModel? args}) {
    context.goNamed(name, extra: args);
  }

  static Future<T?> pushNamed<T>(BuildContext context, String name, {TransmitArgsModel? args}) async {
    return await context.pushNamed<T>(name, extra: args);
  }

  static void goNamed(BuildContext context, String name, {TransmitArgsModel? args}) {
    context.goNamed(name, extra: args);
  }
  /// 返回上一頁
  static void pop(BuildContext context, [Object? result]) {
    context.pop(result);
  }

  static Widget pushNamedBtn(
    BuildContext context, 
    String routeName, 
    IconData icon, {
    TransmitArgsModel? args,
    Color? color,
    double? size,
  }) {
    return IconButton(
      icon: Icon(icon, color: color, size: size),
      onPressed: () => pushNamed(context, routeName, args: args),
    );
  }

  static Widget goNamedBtn(
    BuildContext context, 
    String routeName, 
    IconData icon, {
    TransmitArgsModel? args,
    Color? color,
    double? size,
  }) {
    return IconButton(
      icon: Icon(icon, color: color, size: size),
      onPressed: () => goNamed(context, routeName, args: args),
    );
  }
  /// 返回一個帶有 goNamed 邏輯的 IconButton
  static Widget goBtn(
    BuildContext context, 
    String routeName, 
    IconData icon, {
    TransmitArgsModel? args,
    Color? color,
    double? size,
  }) {
    return IconButton(
      icon: Icon(icon, color: color, size: size),
      onPressed: () => go(context, routeName, args: args),
    );
  }
}