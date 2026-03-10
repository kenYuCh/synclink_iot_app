// client/lib/src/views/gemini_view.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:synclinkiotapp_flutter/common/providers/gemini_provider.dart';

class GeminiView extends ConsumerWidget {
  const GeminiView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final geminiState = ref.watch(geminiProvider);
    final isLoading = ref.watch(geminiLoadingProvider);
    final textController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Gemini AI')),
      body: Column(
        children: [
          // 歷史紀錄區域
          Expanded(
            child: geminiState.when(
              data: (list) => ListView.builder(
                itemCount: list.length,
                itemBuilder: (context, index) => ListTile(
                  title: Text("問: ${list[index].ingredients}"),
                  subtitle: Text("AI: ${list[index].text}"),
                  isThreeLine: true,
                ),
              ),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, _) => Center(child: Text('發生錯誤: $err')),
            ),
          ),
          
          // 輸入區域
          if (isLoading) const LinearProgressIndicator(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: textController,
                    decoration: const InputDecoration(hintText: '輸入食材...'),
                    enabled: !isLoading,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: isLoading ? null : () {
                    ref.read(geminiProvider.notifier).ask(textController.text);
                    textController.clear();
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}