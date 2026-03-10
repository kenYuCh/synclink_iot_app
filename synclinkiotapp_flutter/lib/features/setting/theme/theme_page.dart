import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:synclinkiotapp_flutter/common/forms/app_form_reader.dart';
import 'package:synclinkiotapp_flutter/common/models/transmit_data_model.dart';
import 'package:synclinkiotapp_flutter/common/nav/goto_page.dart';
import 'package:synclinkiotapp_flutter/components/app_radio_select_title.dart';
import 'package:synclinkiotapp_flutter/components/app_switch_list_tile.dart';
import 'package:synclinkiotapp_flutter/features/setting/theme/constants.dart';
import 'package:synclinkiotapp_flutter/features/setting/theme/provider.dart';
import 'package:synclinkiotapp_flutter/features/setting/theme/theme_save.dart';



class ThemePage extends ConsumerStatefulWidget {
  final TransmitArgsModel? transmitArgs;
  const ThemePage({super.key, this.transmitArgs});
  @override
  ConsumerState<ThemePage> createState() => _ThemePageState();
}

class _ThemePageState extends ConsumerState<ThemePage> {
  @override
  void initState() {
    super.initState();
    // 💡 初始化：將全域 Provider 的值填充進表單暫存
    _initializeData();
  }

  void _initializeData() {
    final args = widget.transmitArgs?.args;
    if (args == null) return;
    final app = AppFormReader(ref);
    Future.microtask(() {
      app.updateBoolean(ThemeEditKey.isDarkMode, args[ThemeEditKey.isDarkMode] ?? false);

      final int savedSizeKey = args[ThemeEditKey.fontSizeV2] ?? 16;
      final String label = AppFontSizeOptions.getFontSizeLabel(savedSizeKey);
      app.updateSingleSelect(ThemeEditKey.fontSizeV2, label); // 存入 Label
      // app.updateSingleSelect(ThemeEditKey.fontSizeV2, re);
      app.updateSingleSelect(ThemeEditKey.fontFamily, args[ThemeEditKey.fontFamily]?.toString() ?? 'Roboto');
    });
    print("ThemePage initState: ${args[ThemeEditKey.isDarkMode]}");
    // print("ThemePage initState: ${args[ThemeEditKey.fontSizeV2]}");
    print("ThemePage initState: ${args[ThemeEditKey.fontFamily]}");

  }

  @override
  Widget build(BuildContext context) {
    final fontFamilyOptions = ref.watch(fontFamilyOptionsProvider).value ?? [];
    final args = widget.transmitArgs?.args;
    return Scaffold(
      appBar: AppBar(
        title: const Text('顯示與外觀'),
        leading: IconButton(
          onPressed: () {
            // 💡 返回時清理 Key，避免影響其他頁面
            AppFormReader(ref).clearKeys(ThemeEditKey.allKeys);
            AppNav.pop(context);
          },
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        actions: [
          IconButton(
            onPressed: () async => await onSaveTheme(context, ref),
            icon: const Icon(Icons.save_rounded),
          ),
        ],
      ),
      body: ListView(
        children: [
          _buildSectionTitle('通用設定'),
          AppSwitchListTile(
            title: '深色模式',
            subtitle: args?[ThemeEditKey.isDarkMode] ?? false ? '目前為深色外觀' : '目前為淺色外觀',
            icon: args?[ThemeEditKey.isDarkMode] ?? false ? Icons.dark_mode : Icons.light_mode,
            fieldKey: ThemeEditKey.isDarkMode,
            initialValue: args?[ThemeEditKey.isDarkMode] ?? false,
          ),
          const Divider(height: 1),
          _buildSectionTitle('文字顯示'),

          // AppEditListTile(
          //   icon: Icons.format_size,
          //   title: '字體大小 (px)',
          //   fieldKey: ThemeEditKey.fontSize,
          //   fieldInputType: FieldInputType.int,
          //   min: 8,
          //   max: 24,
          //   initialValue: args?[ThemeEditKey.fontSize]?.toString() ?? '16',
          //   subtitleFormatter: (val) => "$val px",
          // ),

          AppRadioTile<String>(
            icon: Icons.format_size,
            title: '字體大小',
            fieldKey: ThemeEditKey.fontSizeV2,
            // 💡 從 args 拿到數字後，轉成文字作為初始值
            initialValue: AppFontSizeOptions.getFontSizeLabel(args?[ThemeEditKey.fontSizeV2] ?? 16),
            labelMapper: (option) => option, // 選項就是 S, M, L...
            itemKey: (option) => option,
            options: AppFontSizeOptions.allOptions.map((e) => e.label).toList(), // 傳入 ['S', 'M', 'L'...]
          ),

          AppRadioTile<String>(
            icon: Icons.font_download,
            title: '字體家族',
            fieldKey: ThemeEditKey.fontFamily,
            initialValue: args?[ThemeEditKey.fontFamily]?.toString() ?? 'Roboto',
            labelMapper: (option) => option,
            itemKey: (option) => option,
            options: fontFamilyOptions,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(title,
          style: TextStyle(
              fontSize: 13,
              color: Colors.blue.shade700,
              fontWeight: FontWeight.bold)),
    );
  }
}