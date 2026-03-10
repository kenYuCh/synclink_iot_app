// 負責管理個人資料的 Notifier
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/features/setting/theme/constants.dart';

class ThemeNotifier extends StateNotifier<ThemeModel> {
  ThemeNotifier()
      : super(ThemeModel(
            isDarkMode: false,
            fontSize: AppFontSizeOptions.getFontSize("L"),
            fontFamily: 'Roboto',
          ));

  // 儲存成功後更新此狀態
  void update(ThemeModel theme) {
    state = theme;
  }
}

final themeProvider = StateNotifierProvider<ThemeNotifier, ThemeModel>(
    (ref) => ThemeNotifier());




final fontFamilyOptionsProvider =
    FutureProvider<List<String>>((ref) async {
  return [
    'Roboto',
    'Open Sans',
    'Montserrat',
    'Poppins',
    'Lato',
  ];
});