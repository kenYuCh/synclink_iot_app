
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

// --- 全域 Provider 保持不變 ---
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

    // 初始化 Provider
    if (selectedSet == null && initialValue != null && initialValue!.isNotEmpty) {
      Future.microtask(() {
        if (ref.read(appMultiSelectionProvider(fieldKey)) == null) {
          ref.read(appMultiSelectionProvider(fieldKey).notifier).state = initialValue!.toSet();
        }
      });
    }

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

class _AppDynamicScheduleTimerCheckboxGroup<T> extends ConsumerStatefulWidget {
  final String fieldKey;
  final List<T> options;
  final String Function(T) labelMapper;
  final dynamic Function(T) itemKey;

  const _AppDynamicScheduleTimerCheckboxGroup({
    super.key,
    required this.fieldKey,
    required this.options,
    required this.labelMapper,
    required this.itemKey,
  });

  @override
  ConsumerState<_AppDynamicScheduleTimerCheckboxGroup<T>> createState() =>
      _AppDynamicScheduleTimerCheckboxGroupState<T>();
}

class _AppDynamicScheduleTimerCheckboxGroupState<T>
    extends ConsumerState<_AppDynamicScheduleTimerCheckboxGroup<T>> {
  
  // 💡 本地快取：保留所有「編輯過」的資料，與是否勾選無關
  final Map<String, T> _editedCache = {};

  @override
  void initState() {
    super.initState();
    // 將目前 Provider 中已選取的項目先存入快取
    final currentSelected = ref.read(appMultiSelectionProvider(widget.fieldKey));
    if (currentSelected != null) {
      for (var item in currentSelected) {
        _editedCache[widget.itemKey(item as T).toString()] = item as T;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final selectedSet = ref.watch(appMultiSelectionProvider(widget.fieldKey));
    final searchQuery = ref.watch(_checkboxSearchProvider(widget.fieldKey)).toLowerCase();
    final colorScheme = Theme.of(context).colorScheme;

    final filteredOptions = widget.options.where((option) {
      if (searchQuery.isEmpty) return true;
      return widget.labelMapper(option).toLowerCase().contains(searchQuery) ||
          widget.itemKey(option).toString().toLowerCase().contains(searchQuery);
    }).toList();

    return Column(
      children: [
        // 搜尋框
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: TextField(
            decoration: InputDecoration(
              hintText: '搜尋內容...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => ref.read(_checkboxSearchProvider(widget.fieldKey).notifier).state = "",
                    )
                  : null,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              contentPadding: EdgeInsets.zero,
            ),
            onChanged: (val) => ref.read(_checkboxSearchProvider(widget.fieldKey).notifier).state = val,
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
                    final String optionKey = widget.itemKey(rawOption).toString();
                    
                    // 💡 核心邏輯：優先從快取取資料，沒有才用原始資料
                    final T currentTimerData = _editedCache[optionKey] ?? rawOption;

                    // 檢查是否已勾選
                    bool isSelected = false;
                    if (selectedSet != null) {
                      isSelected = selectedSet.any((item) => widget.itemKey(item as T).toString() == optionKey);
                    }

                    final timer = currentTimerData as ScheduleTimer;

                    return CheckboxListTile(
                      title: Text(widget.labelMapper(rawOption),
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: _buildSubtitle(timer, colorScheme),
                      value: isSelected,
                      secondary: IconButton(
                        onPressed: () async {
                          // 傳入目前快取中的 timer (確保進去編輯時是最新狀態)
                          final result = await AppNav.pushNamed(context,
                              AppRoutes.scheduleTimerEdit,
                              args: TransmitArgsModel(
                                operationMode: OperationMode.uiCreate,
                                args: {'option': timer},
                              ));

                          if (result != null && result is ScheduleTimer) {
                            setState(() {
                              // 1. 無論是否勾選，都要更新本地快取 (保留資料)
                              _editedCache[optionKey] = result as T;
                            });

                            // 2. 如果目前是勾選狀態，同步更新 Provider 的內容
                            if (isSelected) {
                              final notifier = ref.read(appMultiSelectionProvider(widget.fieldKey).notifier);
                              final currentSet = {...notifier.state ?? {}};
                              currentSet.removeWhere((item) => widget.itemKey(item as T).toString() == optionKey);
                              currentSet.add(result as T);
                              notifier.state = currentSet;
                            }
                          }
                        },
                        icon: const Icon(Icons.settings_suggest_rounded),
                      ),
                      controlAffinity: ListTileControlAffinity.leading,
                      onChanged: (bool? checked) {
                        final notifier = ref.read(appMultiSelectionProvider(widget.fieldKey).notifier);
                        final currentSet = {...notifier.state ?? {}};
                        
                        if (checked == true) {
                          // 勾選：從快取抓取最新的資料放入 Provider
                          currentSet.add(_editedCache[optionKey] ?? rawOption);
                        } else {
                          // 取消勾選：只從選取清單移除，不影響 _editedCache
                          currentSet.removeWhere((item) => widget.itemKey(item as T).toString() == optionKey);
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

  Widget _buildSubtitle(ScheduleTimer timer, ColorScheme colorScheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 4),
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
    );
  }
}