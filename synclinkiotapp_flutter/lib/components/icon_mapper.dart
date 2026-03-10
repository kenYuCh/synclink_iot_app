

import 'package:flutter/material.dart';

class IconMapper {
  static final List<IconSetup> iconSetupList = [
    IconSetup(code: 19933, icon: Icons.thermostat, color: Colors.black),
    IconSetup(code: 19934, icon: Icons.water_drop, color: Colors.black),
    IconSetup(code: 19935, icon: Icons.bolt, color: Colors.black),
    IconSetup(code: 19936, icon: Icons.air, color: Colors.black),
    IconSetup(code: 19937, icon: Icons.lightbulb, color: Colors.black),
  ];

  // 取得對應的 Setup 物件（內部私有工具）
  static IconSetup? _getSetup(int? code) {
    try {
      return iconSetupList.firstWhere((e) => e.code == code);
    } catch (_) {
      return null; // 找不到回傳 null
    }
  }
  /// 根據 code 取得圖示
  static IconData getIcon(int? code) {
    return _getSetup(code)?.icon ?? Icons.sensors; // 預設圖示
  }

  /// 根據 code 取得顏色，若無則使用 Theme 的主色
  static Color getIconColor(int? code, ColorScheme colorScheme) {
    return _getSetup(code)?.color ?? colorScheme.primary;
  }
}


class IconSetup {
  final int code;
  final IconData icon;
  final Color? color;
  final String? url;
  IconSetup({required this.code, required this.icon, this.color, this.url});

  factory IconSetup.fromJson(Map<String, dynamic> json) {
    return IconSetup(
      code: json['code'],
      icon: json['icon'],
      color: json['color'],
      url: json['url'],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'icon': icon,
      'color': color,
      'url': url,
    };
  }
}
