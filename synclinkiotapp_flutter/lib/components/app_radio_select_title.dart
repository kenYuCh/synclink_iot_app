import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:synclinkiotapp_flutter/common/providers/app_data_provider.dart';
import 'package:synclinkiotapp_flutter/components/app_list_tile.dart';

// --- 全域 Provider ---
// 搜尋過濾文字
final _radioSearchProvider = StateProvider.autoDispose.family<String, String>((ref, key) => "");

/// 單選 Tile 元件：支援 initialValue 導入資料庫數據
class AppRadioTile<T> extends ConsumerWidget {
  final String title;
  final String fieldKey;
  final List<T> options;
  final T? initialValue; // <-- 新增：導入資料庫數據的關鍵
  final String Function(T) labelMapper;
  final dynamic Function(T) itemKey;
  final IconData icon;

  const AppRadioTile({
    super.key,
    required this.title,
    required this.fieldKey,
    required this.options,
    this.initialValue, // 初始化數據
    required this.labelMapper,
    required this.itemKey,
    this.icon = Icons.layers_rounded,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 監聽選中狀態
    final selectedItem = ref.watch(appEditListTileProvider(fieldKey));

    // --- 自動導入邏輯 ---
    // 若 Provider 為 null 且有初始數據，則進行初次同步
    if (selectedItem == null && initialValue != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final current = ref.read(appEditListTileProvider(fieldKey));
        if (current == null) {
          ref.read(appEditListTileProvider(fieldKey).notifier).state = initialValue;
        }
      });
    }

    // 更新副標題文字
    final displaySubtitle = selectedItem != null 
        ? labelMapper(selectedItem as T) 
        : '...';

    return AppListTile(
      title: title,
      subtitle: displaySubtitle,
      icon: icon,
      onTap: () => _showRadioSheet(context),
    );
  }

  void _showRadioSheet(BuildContext context) {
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
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              const Divider(height: 1),
              Expanded(
                child: _AppDynamicRadioGroup<T>(
                  fieldKey: fieldKey,
                  options: options,
                  labelMapper: labelMapper,
                  itemKey: itemKey,
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}

// --- 內部的單選群組實作 (私有類別) ---
class _AppDynamicRadioGroup<T> extends ConsumerWidget {
  final String fieldKey;
  final List<T> options;
  final String Function(T) labelMapper;
  final dynamic Function(T) itemKey;

  const _AppDynamicRadioGroup({
    required this.fieldKey,
    required this.options,
    required this.labelMapper,
    required this.itemKey,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedItem = ref.watch(appEditListTileProvider(fieldKey));
    final searchQuery = ref.watch(_radioSearchProvider(fieldKey)).toLowerCase();
    final colorScheme = Theme.of(context).colorScheme;

    final filteredOptions = options.where((option) {
      if (searchQuery.isEmpty) return true;
      final label = labelMapper(option).toLowerCase();
      final key = itemKey(option).toString().toLowerCase();
      return label.contains(searchQuery) || key.contains(searchQuery);
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: TextField(
            decoration: InputDecoration(
              hintText: '搜尋內容...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              contentPadding: EdgeInsets.zero,
              suffixIcon: searchQuery.isNotEmpty 
                ? IconButton(
                    icon: const Icon(Icons.clear), 
                    onPressed: () => ref.read(_radioSearchProvider(fieldKey).notifier).state = "",
                  ) 
                : null,
            ),
            onChanged: (value) => ref.read(_radioSearchProvider(fieldKey).notifier).state = value,
          ),
        ),
        const Divider(),
        Expanded(
          child: filteredOptions.isEmpty
            ? const Center(child: Text("找不到匹配的項目"))
            : ListView.builder(
                itemCount: filteredOptions.length,
                itemBuilder: (context, index) {
                  final option = filteredOptions[index];
                  final optionKey = itemKey(option);
                  
                  // 使用 itemKey 比對，增加強健性
                  final isSelected = selectedItem != null && itemKey(selectedItem as T) == optionKey;

                  return RadioListTile<dynamic>(
                    title: Text(
                      labelMapper(option),
                      style: TextStyle(
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        color: isSelected ? colorScheme.primary : colorScheme.onSurface,
                      ),
                    ),
                    subtitle: Text(optionKey.toString(), style: const TextStyle(fontSize: 11)),
                    value: optionKey,
                    groupValue: selectedItem != null ? itemKey(selectedItem as T) : null,
                    activeColor: colorScheme.primary,
                    onChanged: (value) {
                      ref.read(appEditListTileProvider(fieldKey).notifier).state = option;
                      Future.delayed(const Duration(milliseconds: 200), () {
                        if (context.mounted) Navigator.pop(context);
                      });
                    },
                  );
                },
              ),
        ),
      ],
    );
  }
}