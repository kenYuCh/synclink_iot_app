import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/common/models/transmit_data_model.dart';
import 'package:synclinkiotapp_flutter/common/nav/goto_page.dart';
import 'package:synclinkiotapp_flutter/features/auth/auth_provider.dart';
import 'package:synclinkiotapp_flutter/common/providers/router_provider.dart';
import 'package:synclinkiotapp_flutter/components/app_list_tile.dart';
import 'package:synclinkiotapp_flutter/features/setting/profile/constants.dart';
import 'package:synclinkiotapp_flutter/features/setting/profile/provider.dart';
import 'package:synclinkiotapp_flutter/features/setting/reset_password/constants.dart';
import 'package:synclinkiotapp_flutter/features/setting/reset_password/provider.dart';
import 'package:synclinkiotapp_flutter/features/setting/theme/constants.dart';
import 'package:synclinkiotapp_flutter/common/ui_export.dart';


class SettingPage extends ConsumerWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider);
    final resetPassword = ref.watch(restPasswordProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('設定'), centerTitle: true),
      body: Column(
        children: [
          const SizedBox(height: 20),
          // Profile CircleIcon
          Center(
            child: CircleAvatar(
              radius: 45,
              backgroundColor: Colors.grey.shade200,
              child: const Icon(Icons.person, size: 50, color: Colors.grey),
            ),
          ),
          const SizedBox(height: 30),

          // 選單列表
          _buildMenuTile(
            context,
            icon: Icons.person_outline,
            title: '個人資料',
            subtitle: '名稱、地址、電話與設備統計',
            onTap: () => AppNav.goNamed(context, AppRoutes.profile,
                args: TransmitArgsModel(
                    operationMode: OperationMode.uiEdit,
                    args: {
                      // 💡 傳遞來自 Provider 的最新資料
                      ProfileEditKey.name: profile.authUserId.toString(),
                      ProfileEditKey.account: profile.account,
                      ProfileEditKey.address: profile.address,
                      ProfileEditKey.phone: profile.phone,
                    })),
          ),
          //
          _buildMenuTile(
            context,
            icon: Icons.lock_person_outlined,
            title: '密碼修改',
            subtitle: '修改密碼',
            onTap: () => AppNav.goNamed(context, AppRoutes.resetPassword,
                args: TransmitArgsModel(
                    operationMode: OperationMode.uiEdit,
                    args: {
                      ResetPasswordEditKey.oldPassword:
                          resetPassword.oldPassword,
                      ResetPasswordEditKey.newPassword:
                          resetPassword.newPassword,
                      ResetPasswordEditKey.confirmPassword:
                          resetPassword.confirmPassword,
                    })),
          ),
          _buildMenuTile(
            context,
            icon: Icons.card_membership_outlined,
            title: '訂閱管理',
            subtitle: '方案細節與續約設定',
            onTap: () => AppNav.goNamed(context, AppRoutes.subscription,
                args: TransmitArgsModel(
                    operationMode: OperationMode.uiEdit, args: {})),
          ),
          _buildMenuTile(
            context,
            icon: Icons.palette_outlined,
            title: '主題',
            subtitle: '主題設定',
            onTap: () => AppNav.goNamed(context, AppRoutes.theme,
                args: TransmitArgsModel(
                    operationMode: OperationMode.uiEdit, args: {
                      ThemeEditKey.isDarkMode: context.theme.brightness == Brightness.dark ? true : false,
                      ThemeEditKey.fontSizeV2: context.theme.textTheme.bodyLarge?.fontSize?.toInt() ?? 16,
                      ThemeEditKey.fontFamily: context.theme.textTheme.bodyLarge?.fontFamily?.toString() ?? 'Roboto',
                    })),
          ),

          const Spacer(),
          // Logout Button
          Padding(
            padding: const EdgeInsets.all(24),
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade50,
                foregroundColor: Colors.red,
                minimumSize: const Size(double.infinity, 54),
                elevation: 0,
              ),
              onPressed: () => ref.read(authProvider.notifier).logout(),
              icon: const Icon(Icons.logout),
              label: const Text('登出系統',
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuTile(BuildContext context,
      {required IconData icon,
      required String title,
      required String subtitle,
      required VoidCallback onTap}) {
    return AppListTile(
        icon: icon, title: title, subtitle: subtitle, onTap: onTap);
  }
}
