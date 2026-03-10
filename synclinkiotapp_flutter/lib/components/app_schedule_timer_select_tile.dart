
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/common/models/transmit_data_model.dart';
import 'package:synclinkiotapp_flutter/common/providers/app_data_provider.dart';
import 'package:synclinkiotapp_flutter/common/providers/router_provider.dart';
import 'package:synclinkiotapp_flutter/common/nav/goto_page.dart';
import 'package:synclinkiotapp_flutter/components/app_list_tile.dart';


final _checkboxSearchProvider = StateProvider.autoDispose.family<String, String>((ref, key) => "");

class AppScheduleTimerSelectionTile<T> extends ConsumerWidget {
  final String title;
  final String fieldKey;
  final List<T> options;
  final List<T>? initialValue; 
  final String Function(T) labelMapper;
  final dynamic Function(T) itemKey;
  final IconData icon;

  const AppScheduleTimerSelectionTile({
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
    final selectedSet = ref.watch(appMultiSelectionProvider(fieldKey));
    if (selectedSet == null && initialValue != null && initialValue!.isNotEmpty) {
      Future.microtask(() {
        // 再次檢查 read，避免並發 build 導致的重複賦值
        if (ref.read(appMultiSelectionProvider(fieldKey)) == null) {
          ref.read(appMultiSelectionProvider(fieldKey).notifier).state = initialValue!.toSet();
        }
      }
    );
  }


    // 這裡同樣建議從 selectedSet 渲染，確保顯示的是最新編輯後的值
    final displaySubtitle = selectedSet == null || selectedSet.isEmpty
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
                child: _AppDynamicScheduleTimerCheckboxGroup<T>(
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

class _AppDynamicScheduleTimerCheckboxGroup<T> extends ConsumerWidget {
  final String fieldKey;
  final List<T> options;
  final String Function(T) labelMapper;
  final dynamic Function(T) itemKey;

  const _AppDynamicScheduleTimerCheckboxGroup({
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
                    final T rawOption = filteredOptions[index];
                    final String optionKey = itemKey(rawOption).toString();
                    T? currentSelected;
                    if (selectedSet != null) {
                      for (var item in selectedSet) {
                        if (itemKey(item as T).toString() == optionKey) {
                          currentSelected = item as T;
                          break;
                        }
                      }
                    }
                    final bool isSelected = currentSelected != null;
                    final timer = (currentSelected ?? rawOption) as ScheduleTimer;
                    return CheckboxListTile(
                      title: Text(labelMapper(rawOption), style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          // 這裡的 timer 會因為 notifier.state 改變而重新渲染最新值
                          Text(
                            "時間: ${timer.startTime} ~ ${timer.stopTime}",
                            style: TextStyle(fontSize: 12, color: colorScheme.onSurfaceVariant),
                          ),
                          Text(
                            "持續: ${timer.duration}s / 間隔: ${timer.interval}s",
                            style: TextStyle(fontSize: 11, color: colorScheme.outline),
                          ),
                          Text(
                            timer.enabled ? "● 已啟用" : "○ 未啟用",
                            style: TextStyle(
                              fontSize: 11, 
                              color: timer.enabled ? Colors.green : Colors.grey,
                              fontWeight: timer.enabled ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                      value: isSelected,
                      secondary: IconButton(
                        onPressed: () async {
                          // 🚀 傳入目前的 timer (可能是編輯過後的) 到編輯頁
                          final result = await AppNav.pushNamed(context, 
                            AppRoutes.scheduleTimerEdit, 
                              args: TransmitArgsModel(
                                operationMode: OperationMode.uiCreate,
                                args: {
                                  'option': timer,
                                },
                              )
                            );
                          
                          if (result != null && result is ScheduleTimer) {
                            final notifier = ref.read(appMultiSelectionProvider(fieldKey).notifier);
                            final currentSet = {...notifier.state ?? {}};
                            
                            // 根據 Key 移除舊的，加入新的 (result)
                            currentSet.removeWhere((item) => itemKey(item as T) == optionKey);
                            currentSet.add(result as T);
                            
                            notifier.state = currentSet; // 觸發重繪
                          }
                        }, 
                      icon: const Icon(Icons.settings_suggest_rounded)),
                      controlAffinity: ListTileControlAffinity.leading,
                      onChanged: (bool? checked) {
                        final notifier = ref.read(appMultiSelectionProvider(fieldKey).notifier);
                        final currentSet = {...notifier.state ?? {}};
                        if (checked == true) {
                          // 勾選時，如果是曾經編輯過的，應該保留編輯後的物件
                          currentSet.add(timer as T);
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





