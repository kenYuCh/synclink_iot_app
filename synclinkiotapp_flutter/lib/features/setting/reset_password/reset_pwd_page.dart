import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/common/forms/app_form_reader.dart';
import 'package:synclinkiotapp_flutter/common/models/transmit_data_model.dart';
import 'package:synclinkiotapp_flutter/components/app_edit_list_tile.dart';
import 'package:synclinkiotapp_flutter/features/setting/reset_password/constants.dart';
import 'package:synclinkiotapp_flutter/features/setting/reset_password/reset_pwd_save.dart';

class ResetPasswordPage extends ConsumerStatefulWidget {
  final TransmitArgsModel? transmitArgs;
  const ResetPasswordPage({super.key, this.transmitArgs});
  @override
  ConsumerState<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends ConsumerState<ResetPasswordPage> {
  @override
  void initState() {
    super.initState();
    _initializeProfile();
  }

  void _initializeProfile() {
    final args = widget.transmitArgs?.args;
    if (args == null) return;
    Future.microtask(() {
      final app = AppFormReader(ref);
      // 假設預填資料
      app.updateText(ResetPasswordEditKey.oldPassword,
          widget.transmitArgs?.args[ResetPasswordEditKey.oldPassword] ?? '');
      app.updateText(ResetPasswordEditKey.newPassword,
          widget.transmitArgs?.args[ResetPasswordEditKey.newPassword] ?? '');
      app.updateText(
          ResetPasswordEditKey.confirmPassword,
          widget.transmitArgs?.args[ResetPasswordEditKey.confirmPassword] ??
              '');
    });
  }

  @override
  Widget build(BuildContext context) {
    final args = widget.transmitArgs?.args;
    return Scaffold(
      appBar: AppBar(
        title: const Text('密碼'),
        actions: [
          IconButton(
              onPressed: () async{
                await onSaveResetPassword(context, ref);
              },
              icon: const Icon(Icons.save_rounded)),
        ],
      ),
      body: Column(
        children: [
          AppEditListTile(
              title: '原始密碼',
              fieldKey: ResetPasswordEditKey.oldPassword,
              icon: Icons.lock_rounded,
              fieldInputType: FieldInputType.password,
              initialValue: args?[ResetPasswordEditKey.oldPassword] ?? ''
          ),
          AppEditListTile(
              title: '輸入新密碼',
              fieldKey: ResetPasswordEditKey.newPassword,
              icon: Icons.lock_rounded,
              fieldInputType: FieldInputType.password,
              initialValue: args?[ResetPasswordEditKey.newPassword] ?? ''
          ),
          AppEditListTile(
              title: '請再次輸入最新密碼',
              fieldKey: ResetPasswordEditKey.confirmPassword,
              icon: Icons.lock_rounded,
              fieldInputType: FieldInputType.password,
              initialValue: args?[ResetPasswordEditKey.confirmPassword] ?? ''
          ),
        ],
      ),
    );
  }
}
