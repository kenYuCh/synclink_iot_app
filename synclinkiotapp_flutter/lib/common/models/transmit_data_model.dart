import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';

// 定義 頁面操作模式: 新增、編輯、刪除、詳情..
// 路由傳輸資料模型
class TransmitArgsModel {
  final OperationMode? operationMode;
  final Map<String, dynamic> args;
  TransmitArgsModel({
    this.operationMode, 
    required this.args,
  });

  factory TransmitArgsModel.fromJson(Map<String, dynamic> json) {
    return TransmitArgsModel(
      operationMode: OperationMode.fromJson(json['operationMode']),
      args: json['args'],
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'operationMode': operationMode?.toJson(),
      'args': args,
    };
  }
}
