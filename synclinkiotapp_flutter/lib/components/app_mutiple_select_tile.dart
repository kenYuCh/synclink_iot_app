
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/common/models/transmit_data_model.dart';
import 'package:synclinkiotapp_flutter/common/providers/app_data_provider.dart';
import 'package:synclinkiotapp_flutter/common/providers/router_provider.dart';
import 'package:synclinkiotapp_flutter/features/rule/rule_provider.dart';
import 'package:synclinkiotapp_flutter/common/nav/goto_page.dart';
import 'package:synclinkiotapp_flutter/components/app_list_tile.dart';

// --- 全域 Provider (建議放在同一檔案內或 state 檔案) ---
final _checkboxSearchProvider = StateProvider.autoDispose.family<String, String>((ref, key) => "");

class AppMultiSelectionTile<T> extends ConsumerWidget {
  final String title;
  final String fieldKey;
  final List<T> options;
  final List<T>? initialValue; // <-- 導入資料庫數據的關鍵
  final String Function(T) labelMapper;
  final dynamic Function(T) itemKey;
  final IconData icon;

  const AppMultiSelectionTile({
    super.key,
    required this.title,
    required this.fieldKey,
    required this.options,
    this.initialValue,
    required this.labelMapper,
    required this.itemKey,
    this.icon = Icons.layers_rounded,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 監聽當前選中的集合
    final selectedSet = ref.watch(appMultiSelectionProvider(fieldKey));

    if (selectedSet == null && initialValue != null && initialValue!.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        // 只有在真的為 null 時才填入，這代表是「第一次掛載」
        if (ref.read(appMultiSelectionProvider(fieldKey)) == null) {
          ref.read(appMultiSelectionProvider(fieldKey).notifier).state = initialValue!.toSet();
        }
      });
    }


    // 生成 Subtitle 文字（例如：選項 A, 選項 B...）
    final displaySubtitle = selectedSet == null
        ? '未選擇'
        : selectedSet.map((item) => labelMapper(item as T)).join(', ');

    return AppListTile(
      title: title,
      subtitle: displaySubtitle,
      icon: icon,
      onTap: () => _openSelectionSheet(context),
    );
  }

  void _openSelectionSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.8,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildAppBar(context),
              Expanded(
                child: _AppDynamicMutipleCheckboxGroup<T>(
                  fieldKey: fieldKey,
                  options: options,
                  labelMapper: labelMapper,
                  itemKey: itemKey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return AppBar(
      title: Text(title),
      automaticallyImplyLeading: false,
      backgroundColor: Colors.transparent,
      elevation: 0,
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('完成', style: TextStyle(fontWeight: FontWeight.bold)),
        )
      ],
    );
  }
}


// --- 內部的選單實作 (私有類別) ---
class _AppDynamicMutipleCheckboxGroup<T> extends ConsumerWidget {
  final String fieldKey;
  final List<T> options;
  final String Function(T) labelMapper;
  final dynamic Function(T) itemKey;

  const _AppDynamicMutipleCheckboxGroup({
    required this.fieldKey,
    required this.options,
    required this.labelMapper,
    required this.itemKey,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedSet = ref.watch(appMultiSelectionProvider(fieldKey));
    final searchQuery = ref.watch(_checkboxSearchProvider(fieldKey)).toLowerCase();
    final colorScheme = Theme.of(context).colorScheme;

    final filteredOptions = options.where((option) {
      if (searchQuery.isEmpty) return true;
      return labelMapper(option).toLowerCase().contains(searchQuery) ||
             itemKey(option).toString().toLowerCase().contains(searchQuery);
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: TextField(
            decoration: InputDecoration(
              hintText: '搜尋內容...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => ref.read(_checkboxSearchProvider(fieldKey).notifier).state = "",
                    )
                  : null,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              contentPadding: EdgeInsets.zero,
            ),
            onChanged: (val) => ref.read(_checkboxSearchProvider(fieldKey).notifier).state = val,
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: filteredOptions.isEmpty
              ? const Center(child: Text("找不到匹配項目"))
              : ListView.builder(
                  itemCount: filteredOptions.length,
                  itemBuilder: (context, index) {
                    final option = filteredOptions[index];
                    final optionKey = itemKey(option);
                    
                    // 關鍵：使用 itemKey 比對，避免記憶體位址不同的問題
                    final isSelected = selectedSet?.any((item) => itemKey(item as T) == optionKey) ?? false;

                    return CheckboxListTile(
                      title: Text(labelMapper(option)),
                      subtitle: Text(optionKey.toString(), style: TextStyle(fontSize: 11, color: colorScheme.outline)),
                      value: isSelected,
                      secondary: IconButton(onPressed: () {
                        print('option: ${option.toString()}');
                        AppNav.pushNamed(context, AppRoutes.addRule, args: TransmitArgsModel(
                          operationMode: OperationMode.uiCreate,
                          args: {
                            'option': option,
                            'fieldKey': fieldKey,
                          },
                        ));
                      }, icon: const Icon(Icons.settings)),
                      controlAffinity: ListTileControlAffinity.leading,
                      onChanged: (bool? checked) {
                        final notifier = ref.read(appMultiSelectionProvider(fieldKey).notifier);
                        final currentSet = {...notifier.state ?? {}};
                        if (checked == true) {
                          currentSet.add(option);
                        } else {
                          currentSet.removeWhere((item) => itemKey(item as T) == optionKey);
                        }
                        notifier.state = currentSet;
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }
}