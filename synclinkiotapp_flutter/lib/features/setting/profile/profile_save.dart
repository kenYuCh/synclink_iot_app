import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/common/forms/app_form_reader.dart';
import 'package:synclinkiotapp_flutter/common/nav/goto_page.dart';
import 'package:synclinkiotapp_flutter/common/utils/snackbar_utils.dart';
import 'package:synclinkiotapp_flutter/features/setting/profile/constants.dart';
import 'package:synclinkiotapp_flutter/features/setting/profile/provider.dart';



Future<void> onSaveProfile(BuildContext context, WidgetRef ref) async {
  final form = AppFormReader(ref);
  try {
    // 1. 取得表單數據
    final name = form.text(ProfileEditKey.name);
    final account = form.text(ProfileEditKey.account);
    final address = form.text(ProfileEditKey.address);
    final phone = form.text(ProfileEditKey.phone);
    
    // 2. 基礎驗證
    if (name.isEmpty) { showError(context, '名稱 不能為空');return;}
    if (account.isEmpty) { showError(context, 'Email 不能為空');return;}
    if (address.isEmpty) { showError(context, '住址 不能為空');return;}
    if (phone.isEmpty) { showError(context, '電話 不能為空');return;}

    // Upate Data to Provider
    ref.read(profileProvider.notifier).update(ProfileModel(
        account: account, address: address, phone: phone, authUserId: UuidValue.fromString("sad")));
    debugPrint('💾 正在儲存個人資料: $name, $account, $address, $phone');
    // 4. 清理表單狀態 (避免下次進來還有舊殘留)
    form.clearKeys(ProfileEditKey.allKeys);
    // 5. 成功提示並返回
    showSuccess(context, '個人資料更新成功');
    AppNav.pop(context);
  } catch (e) {
    showError(context, '更新失敗: $e');
  }
}








