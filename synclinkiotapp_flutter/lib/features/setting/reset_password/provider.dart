// 負責管理個人資料的 Notifier
import 'package:flutter_riverpod/legacy.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';

class RestPasswordNotifier extends StateNotifier<RestPasswordModel> {
  RestPasswordNotifier()
      : super(RestPasswordModel(
            oldPassword: '',
            newPassword: '',
            confirmPassword: '',
          ));
  void update(RestPasswordModel restPassword) {
    state = restPassword;
  }
}

final restPasswordProvider = StateNotifierProvider<RestPasswordNotifier, RestPasswordModel>(
    (ref) => RestPasswordNotifier());
