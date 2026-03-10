import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:synclinkiotapp_flutter/common/forms/app_form_reader.dart';
import 'package:synclinkiotapp_flutter/common/models/transmit_data_model.dart';
import 'package:synclinkiotapp_flutter/common/nav/goto_page.dart';
import 'package:synclinkiotapp_flutter/components/app_edit_list_tile.dart';
import 'package:synclinkiotapp_flutter/features/setting/profile/constants.dart';
import 'package:synclinkiotapp_flutter/features/setting/profile/profile_save.dart';

class ProfilePage extends ConsumerStatefulWidget {
  final TransmitArgsModel? transmitArgs;
  const ProfilePage({super.key, this.transmitArgs});

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  @override
  void initState() {
    super.initState();
    _initializeProfile();
  }

  void _initializeProfile() {
    // 💡 從你的數據源 (例如 authProvider 或 profileProvider) 載入初始值
    // final profile = ref.read(userProfileProvider);
    final args = widget.transmitArgs?.args;
    if (args == null) return;
    Future.microtask(() {
      final app = AppFormReader(ref);
      // 假設預填資料
      app.updateText(ProfileEditKey.name,
          widget.transmitArgs?.args[ProfileEditKey.name] ?? '');
      app.updateText(ProfileEditKey.account,
          widget.transmitArgs?.args[ProfileEditKey.account] ?? '');
      app.updateText(ProfileEditKey.address,
          widget.transmitArgs?.args[ProfileEditKey.address] ?? '');
      app.updateText(ProfileEditKey.phone,
          widget.transmitArgs?.args[ProfileEditKey.phone] ?? '');
    });
  }

  @override
  Widget build(BuildContext context) {
    final args = widget.transmitArgs?.args;
    return Scaffold(
      appBar: AppBar(
        title: const Text('個人資料'),
        leading: IconButton(
            onPressed: () {
              AppFormReader(ref).clearKeys(ProfileEditKey.allKeys);
              AppNav.pop(context);
            },
            icon: const Icon(Icons.arrow_back_rounded)),
        actions: [
          IconButton(
              onPressed: () => onSaveProfile(context, ref), // 🚀 使用新的儲存函數
              icon: const Icon(Icons.save_rounded)),
        ],
      ),
      body: ListView(
        children: [
          const SizedBox(height: 12),
          AppEditListTile(
              title: '名稱',
              fieldKey: ProfileEditKey.name,
              icon: Icons.person_outline,
              initialValue: args?[ProfileEditKey.name] ?? ''),
          AppEditListTile(
              title: '帳號',
              fieldKey: ProfileEditKey.account,
              icon: Icons.account_circle_rounded,
              initialValue: args?[ProfileEditKey.account] ?? ''),
          AppEditListTile(
              title: '住址',
              fieldKey: ProfileEditKey.address,
              icon: Icons.location_on_rounded,
              initialValue: args?[ProfileEditKey.address] ?? ''),
          AppEditListTile(
              title: '電話',
              fieldKey: ProfileEditKey.phone,
              icon: Icons.phone_rounded,
              initialValue: args?[ProfileEditKey.phone] ?? ''),
          const Divider(),
          const ListTile(
            title: Text('當前設備數量', style: TextStyle(color: Colors.grey)),
            trailing:
                Text('12 台', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
