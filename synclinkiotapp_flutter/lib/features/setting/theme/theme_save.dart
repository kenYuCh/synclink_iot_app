import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/common/forms/app_form_reader.dart';
import 'package:synclinkiotapp_flutter/common/nav/goto_page.dart';
import 'package:synclinkiotapp_flutter/common/utils/snackbar_utils.dart';
import 'package:synclinkiotapp_flutter/features/setting/theme/constants.dart';
import 'package:synclinkiotapp_flutter/features/setting/theme/provider.dart';


Future<void> onSaveTheme(BuildContext context, WidgetRef ref) async {
  final form = AppFormReader(ref);
  try {
    final isDarkMode = form.boolean(ThemeEditKey.isDarkMode);
    
    // 💡 1. 取得選擇的標籤字串 (S, M, L...)
    final fontSizeLabel = form.singleSelect(ThemeEditKey.fontSizeV2);
    final fontFamily = form.singleSelect(ThemeEditKey.fontFamily);

    if (fontSizeLabel.isEmpty) {
      showError(context, '字體大小 不能為空');
      return;
    }

    // 💡 2. 將標籤轉回數字
    final int actualFontSize = AppFontSizeOptions.getFontSize(fontSizeLabel);

    // 💡 3. 更新到 Provider
    ref.read(themeProvider.notifier).update(ThemeModel(
        isDarkMode: isDarkMode,
        fontSize: actualFontSize,
        fontFamily: fontFamily,
    ));

    debugPrint('💾 儲存成功: $isDarkMode, $actualFontSize ($fontSizeLabel), $fontFamily');
    
    form.clearKeys(ThemeEditKey.allKeys);
    showSuccess(context, '主題更新成功');
    AppNav.pop(context);
  } catch (e) {
    showError(context, '更新失敗: $e');
  }
}