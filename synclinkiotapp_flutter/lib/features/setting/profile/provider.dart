// 負責管理個人資料的 Notifier
import 'package:flutter_riverpod/legacy.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';

class ProfileNotifier extends StateNotifier<ProfileModel> {
  ProfileNotifier()
      : super(ProfileModel(
            authUserId: UuidValue.fromString("sad"),
            account: 'mine@example.com',
            address: '台北市...',
            phone: '0912345678'));

  // 儲存成功後更新此狀態
  void update(ProfileModel profile) {
    state = profile;
  }
}

final profileProvider = StateNotifierProvider<ProfileNotifier, ProfileModel>(
    (ref) => ProfileNotifier());
