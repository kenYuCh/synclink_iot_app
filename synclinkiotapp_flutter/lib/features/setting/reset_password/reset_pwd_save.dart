import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:synclinkiotapp_flutter/common/forms/app_form_reader.dart';
import 'package:synclinkiotapp_flutter/common/nav/goto_page.dart';
import 'package:synclinkiotapp_flutter/common/utils/snackbar_utils.dart';
import 'package:synclinkiotapp_flutter/features/setting/reset_password/constants.dart';


Future<void> onSaveResetPassword(BuildContext context, WidgetRef ref) async {
  final form = AppFormReader(ref);
  try {
    // 1. 取得表單數據
    final oldPassword = form.text(ResetPasswordEditKey.oldPassword);
    final newPassword = form.text(ResetPasswordEditKey.newPassword);
    final confirmPassword = form.text(ResetPasswordEditKey.confirmPassword);
    
    // 2. 基礎驗證
    if (oldPassword.isEmpty) { showError(context, '原始密碼 不能為空');return;}
    if (newPassword.isEmpty) { showError(context, '新密碼 不能為空');return;}
    if (confirmPassword.isEmpty) { showError(context, '確認密碼 不能為空');return;}
    if (newPassword != confirmPassword) { showError(context, '新密碼 與 確認密碼 不一致');return;}
    // 密碼不需儲存在客戶端，做完api就丟棄。
    // Upate Data to Provider
    // ref.read(restPasswordProvider.notifier).update(RestPasswordModel(
    //     oldPassword: oldPassword, newPassword: newPassword, confirmPassword: confirmPassword));
    // debugPrint('💾 正在儲存密碼: $oldPassword, $newPassword, $confirmPassword');
    // 4. 清理表單狀態 (避免下次進來還有舊殘留)
    form.clearKeys(ResetPasswordEditKey.allKeys);
    // 5. 成功提示並返回
    showSuccess(context, '密碼更新成功');
    AppNav.pop(context);
  } catch (e) {
    showError(context, '更新失敗: $e');
  }
}








