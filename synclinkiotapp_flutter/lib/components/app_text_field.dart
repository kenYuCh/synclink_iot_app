import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';


// 文字輸入
class AppTextField extends StatefulWidget {
  final TextEditingController? controller;
  final String? labelText;
  final String? hintText;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final bool isPassword;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final void Function(String)? onChanged;
  final bool readOnly;
  final VoidCallback? onTap;
  final int maxLines;
  final FieldInputType fieldInputType;
  final int? decimalPlaces;
  const AppTextField({
    super.key,
    this.controller,
    this.labelText,
    this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.isPassword = false,
    this.validator,
    this.fieldInputType = FieldInputType.text,
    this.decimalPlaces = 2,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.onChanged,
    this.readOnly = false,
    this.onTap,
    this.maxLines = 1,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  bool _obscureText = true;


  // List<TextInputFormatter> _getEffectiveFormatters() {
  //   if (widget.keyboardType == TextInputType.number) {
  //     // 允許數字 + 一個小數點
  //     return [FilteringTextInputFormatter.allow(RegExp(r'(^\d*\.?\d*)'))];
  //   }
  //   return [];
  // }
  final int? decimalPlaces = 0;

  List<TextInputFormatter> _getEffectiveFormatters() {
    switch (widget.fieldInputType) {
      // --- 1. 整數模式 ---
      case FieldInputType.int:
        return [
          FilteringTextInputFormatter.allow(RegExp(r'^-?\d*')),
          TextInputFormatter.withFunction((oldValue, newValue) {
            final text = newValue.text;

            if (text.isEmpty || text == '-') return newValue;

            // 強制修正 -0 為 0
            if (text == "-0") {
              return const TextEditingValue(
                text: '0',
                selection: TextSelection.collapsed(offset: 1),
              );
            }

            final parsed = int.tryParse(text);
            if (parsed == null) return oldValue;

            final newString = parsed.toString();
            if (newString != text) {
              return TextEditingValue(
                text: newString,
                selection: TextSelection.collapsed(offset: newString.length),
              );
            }
            return newValue;
          }),
        ];

      // --- 2. 小數模式 ---
      case FieldInputType.double:
        return [
          FilteringTextInputFormatter.allow(RegExp(r'^-?\d*\.?\d*')),
          TextInputFormatter.withFunction((oldValue, newValue) {
            final text = newValue.text;

            // 防呆：避免重複小數點與錯誤負號位置
            if (text.split('.').length > 2) return oldValue;
            if (text.lastIndexOf('-') > 0) return oldValue;

            // 小數點位數限制
            if (widget.decimalPlaces != null && text.contains('.')) {
              final parts = text.split('.');
              if (parts.length > 1 && parts[1].length > widget.decimalPlaces!) {
                return oldValue;
              }
            }
            return newValue;
          }),
        ];

      // --- 3. 其他模式 (如 text, date, time) ---
      default:
        return [];
    }
  }



  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(padding: EdgeInsets.symmetric(vertical: 5, horizontal: 0), child: TextFormField(
      controller: widget.controller,
      obscureText: widget.fieldInputType == FieldInputType.password ? _obscureText : false,
      validator: widget.validator,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      onChanged: widget.onChanged,
      readOnly: widget.readOnly,
      onTap: widget.onTap,
      maxLines: widget.maxLines,
      style: const TextStyle(fontSize: 16),
      inputFormatters: _getEffectiveFormatters(),
      autovalidateMode: AutovalidateMode.always,
      decoration: InputDecoration(
        labelText: widget.labelText,
        hintText: widget.hintText,
        prefixIcon: widget.prefixIcon != null ? Icon(widget.prefixIcon, size: 20) : null,
        // 如果是密碼，自動加上顯示/隱藏切換按鈕
        suffixIcon: widget.fieldInputType == FieldInputType.password
            ? IconButton(
                icon: Icon(_obscureText ? Icons.visibility_off : Icons.visibility),
                onPressed: () => setState(() => _obscureText = !_obscureText),
              )
            : widget.suffixIcon,
        
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide(color: colorScheme.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
        filled: true,
        fillColor: widget.readOnly ? Colors.grey.shade100 : Colors.transparent,
      ),
    ));
  }
}




