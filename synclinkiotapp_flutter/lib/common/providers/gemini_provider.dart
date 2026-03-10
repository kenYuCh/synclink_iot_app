// 在你的 Flutter Widget 或 Controller 中
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/main.dart';



/// 控制發送按鈕或 UI 的讀取狀態
final geminiLoadingProvider = StateProvider<bool>((ref) => false);

/// 管理對話歷史紀錄的 Provider
final geminiProvider = StateNotifierProvider<GeminiNotifier, AsyncValue<List<GeminiAiModel>>>((ref) {
  return GeminiNotifier(ref);
});

class GeminiNotifier extends StateNotifier<AsyncValue<List<GeminiAiModel>>> {
  final Ref ref;

  GeminiNotifier(this.ref) : super(const AsyncValue.loading()) {
    refresh(); // 初始化時抓取歷史紀錄
  }

  /// 從伺服器重新獲取歷史紀錄
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    try {
      final history = await client.geminiAi.getGeminiTileText();
      if(history == null) return;
      state = AsyncValue.data(history);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// 發送新問題並更新列表
  Future<void> ask(String ingredients) async {
    ref.read(geminiLoadingProvider.notifier).state = true;
    try {
      // 🎯 調用合併後的 Endpoint
      final result = await client.geminiAi.generateGeminiText(ingredients);
      
      if (result != null) {
        // 將新結果插入到目前列表的最前面
        final currentData = state.value ?? [];
        state = AsyncValue.data([result, ...currentData]);
      }
    } catch (e, st) {
      // 錯誤處理邏輯
      state = AsyncValue.error(e, st);
    } finally {
      ref.read(geminiLoadingProvider.notifier).state = false;
    }
  }
}