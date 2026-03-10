
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/common/models/transmit_data_model.dart';
import 'package:synclinkiotapp_flutter/common/providers/app_data_provider.dart';
import 'package:synclinkiotapp_flutter/common/providers/router_provider.dart';
import 'package:synclinkiotapp_flutter/common/nav/goto_page.dart';
import 'package:synclinkiotapp_flutter/components/app_edit_text_field_page.dart';
import 'package:synclinkiotapp_flutter/components/app_list_tile.dart';

final _obscureStateProvider = StateProvider.family<bool, String>((ref, key) => true);
/// 專門用於「點擊進入編輯頁面」的 ListTile 元件
class AppEditListTile extends ConsumerWidget {
  final String title;
  final String fieldKey;
  final IconData icon;
  final Object? initialValue;
  final TextInputType keyboardType;
  final FieldInputType fieldInputType;
  final double? min;
  final double? max;
  final int? decimalPlaces;
  final String Function(Object?)? subtitleFormatter;
  final String? Function(String?)? validator;

  const AppEditListTile({
    super.key,
    required this.title,
    required this.fieldKey,
    required this.icon,
    this.initialValue,
    this.keyboardType = TextInputType.text,
    this.fieldInputType = FieldInputType.text,
    this.min,
    this.max,
    this.decimalPlaces = 2,
    this.subtitleFormatter,
    this.validator,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 1. 監聽 Riverpod 中的動態數據 (針對特定的 fieldKey)
    final dynamic storedValue = ref.watch(appEditListTileProvider(fieldKey)) ?? initialValue;


    final isPassword = fieldInputType == FieldInputType.password;
    final isObscured = ref.watch(_obscureStateProvider(fieldKey));
    final bool hasData = storedValue?.toString().isNotEmpty ?? false;
    String formattedSubtitle;
    if (isPassword && isObscured && hasData) {
      // 💡 只有在「是密碼」、「隱藏中」且「有資料」時才顯示遮罩
      formattedSubtitle = "••••••••";
    } else if (subtitleFormatter != null && hasData) {
      // 有格式化器且有資料時
      formattedSubtitle = subtitleFormatter!(storedValue);
    } else {
      // 💡 如果沒資料 (hasData == false)，無論是否為密碼都顯示 Select...
      // 如果有資料但不是密碼，就顯示原始文字
      formattedSubtitle = hasData ? storedValue.toString() : "Select...";
    }

    // 2. 決定優先順序：Riverpod 內的值 > 外部傳入的初始值
    if(storedValue == null && initialValue != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        // 再次檢查，防止重複賦值
        if (ref.read(appEditListTileProvider(fieldKey)) == null) {
          ref.read(appEditListTileProvider(fieldKey).notifier).state = initialValue;
        }
      });
    }
    final displayValue = storedValue ?? initialValue; // ... 

    return AppListTile(
      icon: icon,
      title: title,
      // 3. 處理副標題顯示邏輯
      subtitle: formattedSubtitle,
      // subtitle: subtitleFormatter != null 
      //     ? subtitleFormatter!(displayValue) 
      //     : (displayValue?.toString() ?? "Select.."),
      onTap: () => _handleTap(context, ref, displayValue),
      trailing: isPassword ? IconButton(
        icon: Icon(
          isObscured ? Icons.visibility_off_rounded : Icons.visibility_rounded,
          size: 20,
        ),
        onPressed: () {
          ref.read(_obscureStateProvider(fieldKey).notifier).state = !isObscured;
        },
      ) : null,
      
    );
  }

  // 4. 封裝導航與回傳邏輯

  // 4. 封裝導航與回傳邏輯
  Future<void> _handleTap(BuildContext context, WidgetRef ref, Object? currentDisplayValue) async {
    // 根據模式決定鍵盤型態
    TextInputType effectiveKeyboardType;
    
    switch (fieldInputType) {
      case FieldInputType.int:
        // 整數模式：純數字鍵盤，不帶負號或點（視需求可開啟 signed）
        effectiveKeyboardType = const TextInputType.numberWithOptions(signed: true);
        break;
      case FieldInputType.double:
        // 小數模式：支援負號與小數點
        effectiveKeyboardType = const TextInputType.numberWithOptions(signed: true, decimal: true);
        break;
      case FieldInputType.date:
      case FieldInputType.time:
      case FieldInputType.datetime:
        // 選擇器模式：通常不跳鍵盤，或是 readOnly，設定 text 即可
        effectiveKeyboardType = TextInputType.none; 
        break;
      case FieldInputType.password:
        effectiveKeyboardType = TextInputType.visiblePassword;
        break;
      default:
        effectiveKeyboardType = keyboardType; // 預設使用傳入的鍵盤類型
    }
    final result = await AppNav.pushNamed(
      context,
      AppRoutes.textFieldEdit,
      args: TransmitArgsModel(
        operationMode: OperationMode.uiCreate,
        args: {
          EditTextArgsKeys.title: title,
          EditTextArgsKeys.initialValue: currentDisplayValue,
          EditTextArgsKeys.fieldInputType: fieldInputType, // 傳遞新的 EditMode
          EditTextArgsKeys.min: min ?? -1000000,
          EditTextArgsKeys.max: max ?? 1000000,
          EditTextArgsKeys.decimalPlaces: decimalPlaces,
          EditTextArgsKeys.keyboardType: effectiveKeyboardType, // 使用動態判定的鍵盤
          EditTextArgsKeys.validator: validator,
        },
      ),
    );

    // 5. 更新狀態：只要 result 不為空就更新 Provider
    if (result != null) {
      ref.read(appEditListTileProvider(fieldKey).notifier).state = result;
    }
  }
}
