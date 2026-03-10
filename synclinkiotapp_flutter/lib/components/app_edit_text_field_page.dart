import 'package:flutter/material.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/components/app_text_field.dart';
import 'package:flutter/services.dart';

class EditTextArgsKeys {
  static const String title = 'title';
  static const String initialValue = 'initialValue';
  static const String hint = 'hint';
  static const String fieldInputType = 'fieldInputType';
  static const String min = 'min';
  static const String max = 'max';
  static const String decimalPlaces = 'decimalPlaces';
  static const String keyboardType = 'keyboardType';
  static const String inputFormatters = 'inputFormatters';
  static const String validator = 'validator';
}

class EditTextFieldPage extends StatefulWidget {
  final String title;
  final String initialValue;
  final String? hint;
  final FieldInputType fieldInputType;
  final double? min;
  final double? max;
  final int? decimalPlaces;
  final TextInputType keyboardType; // 控制鍵盤類型（數字、Email等）
  final List<TextInputFormatter>? inputFormatters; // 限制輸入格式（例如只准數字）
  final String? Function(String?)? validator; // 驗證邏輯

  const EditTextFieldPage({
    super.key,
    required this.title,
    required this.initialValue,
    this.hint,
    this.fieldInputType = FieldInputType.text,
    this.min,
    this.max,
    this.decimalPlaces = 2,
    this.keyboardType = TextInputType.text,
    this.inputFormatters,
    this.validator,
  });

  @override
  State<EditTextFieldPage> createState() => _EditTextFieldPageState();
}

class _EditTextFieldPageState extends State<EditTextFieldPage> {
  late TextEditingController _controller;
  final _formKey = GlobalKey<FormState>(); // 用於驗證

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleSave() {
    if (_formKey.currentState?.validate() ?? true) {
      String finalValue = _controller.text;
      if (widget.fieldInputType == FieldInputType.double && widget.decimalPlaces != null) {
        // 嘗試解析目前的輸入
        double? val = double.tryParse(finalValue);
        if (val != null) {
          // 核心邏輯：如果輸入 1.2，decimalPlaces 為 4，則變為 1.2000
          finalValue = val.toStringAsFixed(widget.decimalPlaces!);
        }
      }
      Navigator.pop(context, finalValue);
    }
  }

  // --- 專屬驗證邏輯：處理數字範圍 ---
  String? _combinedValidator(String? value) {
    if (value == null || value.isEmpty) return '欄位不能為空';
    if (widget.fieldInputType == FieldInputType.int || widget.fieldInputType == FieldInputType.double) {
      // 1. 防止過長輸入 (例如超過 15 位數)
      if (value.length > 12) return '數字長度過長(最多 12 位數)';
      final numValue = double.tryParse(value);
      if (numValue == null) return '請輸入有效的數字';
      // 2. 數值範圍驗證
      if (widget.min != null && numValue < widget.min!) return '不能小於 ${widget.min}';
      if (widget.max != null && numValue > widget.max!) return '不能大於 ${widget.max}';
      // 3. 額外確保整數模式沒有小數點
      if (widget.fieldInputType == FieldInputType.int && value.contains('.')) {
        return '此欄位僅限整數';
      }
    }
    return widget.validator?.call(value);
  }

  // --- 觸發日期選擇器 ---
  Future<void> _pickDate() async {
    // 嘗試解析現有文字，失敗則用現在日期
    DateTime initialDate = DateTime.tryParse(_controller.text) ?? DateTime.now();
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate, // 使用解析後的時間
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        // 建議補上 padLeft(2, '0') 確保格式固定為 YYYY-MM-DD
        _controller.text = "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
      });
    }
  }

  // --- 觸發時間選擇器 ---
  Future<void> _pickTime() async {
    TimeOfDay initialTime = TimeOfDay.now();
    // 嘗試從 "22:50" 這種格式中解析出時與分
    try {
      if (_controller.text.isNotEmpty) {
        final parts = _controller.text.split(':');
        if (parts.length == 2) {
          initialTime = TimeOfDay(
            hour: int.parse(parts[0]),
            minute: int.parse(parts[1]),
          );
        }
      }
    } catch (e) {
      // 解析失敗則保持為 TimeOfDay.now()
    }
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: initialTime, // 使用解析後的時間
    );
    if (picked != null) {
      setState(() {
        _controller.text = "${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}";
      });
    }
  }


  Future<void> _pickDateTime() async {
    // 1. 嘗試解析控制器目前的文字，如果解析失敗則使用現在時間
    DateTime currentStoredDate;
    try {
      // 假設格式是 "2026-02-09 22:50"
      currentStoredDate = DateTime.parse(_controller.text.replaceAll(' ', 'T'));
    } catch (e) {
      currentStoredDate = DateTime.now();
    }

    // 2. 開啟日期選擇器，並傳入解析後的日期
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: currentStoredDate, // 這裡帶入上次的值
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      // 3. 開啟時間選擇器，並傳入解析後的時間
      TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(currentStoredDate), // 這裡帶入上次的值
      );

      if (pickedTime != null) {
        final finalDateTime = DateTime(
          pickedDate.year,
          pickedDate.month,
          pickedDate.day,
          pickedTime.hour,
          pickedTime.minute,
        );
        
        setState(() {
          _controller.text = 
              "${finalDateTime.year}-${finalDateTime.month.toString().padLeft(2, '0')}-${finalDateTime.day.toString().padLeft(2, '0')} "
              "${finalDateTime.hour.toString().padLeft(2, '0')}:${finalDateTime.minute.toString().padLeft(2, '0')}";
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isPicker = widget.fieldInputType == FieldInputType.date || widget.fieldInputType == FieldInputType.time || widget.fieldInputType == FieldInputType.datetime; //

    return Scaffold(
      appBar: AppBar(
        title: Text('修改${widget.title}'),
        actions: [
          TextButton(
            onPressed: _handleSave,
            child: const Text('完成', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // 套用你封裝過的 AppTextField
              AppTextField(
                controller: _controller,
                labelText: widget.title,
                hintText: widget.hint,
                keyboardType: widget.keyboardType,
                fieldInputType: widget.fieldInputType,
                // 在 AppTextField 內部也要記得支援 inputFormatters 喔
                // inputFormatters: widget.inputFormatters, 
                validator: _combinedValidator,
                readOnly: isPicker,
                decimalPlaces: widget.decimalPlaces,
                
                // 自動開啟鍵盤
                // autofocus: true, 
                suffixIcon: isPicker 
                  ? Icon(widget.fieldInputType == FieldInputType.date ? Icons.calendar_month : Icons.access_time)
                  : IconButton(icon: const Icon(Icons.clear), onPressed: () => _controller.clear()),
                onTap: widget.fieldInputType == FieldInputType.date 
                  ? _pickDate 
                  : (widget.fieldInputType == FieldInputType.time ? _pickTime : (widget.fieldInputType == FieldInputType.datetime ? _pickDateTime : null)),
              
              ),
              const SizedBox(height: 8),
              const Text(
                '修改後請點擊右上角完成儲存',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}



