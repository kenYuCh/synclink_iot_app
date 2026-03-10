class ThemeEditKey {
  static const isDarkMode = "theme-is-dark-mode";
  static const fontSizeV2 = "theme-font-size-v2";
  static const fontFamily = "theme-font-family";
  static const allKeys = [
    isDarkMode,
    fontSizeV2,
    fontFamily,
  ];
  static String fullKey(String tempKey, String field) => "${tempKey}_$field";
}

class AppFontSizeOptions {
  final int key; // 0
  final String label; // 8
  AppFontSizeOptions({required this.key, required this.label});

// 💡 定義靜態列表
  static final List<AppFontSizeOptions> allOptions = [
    AppFontSizeOptions(key: 10, label: "S"),
    AppFontSizeOptions(key: 12, label: "M"),
    AppFontSizeOptions(key: 16, label: "L"),
    AppFontSizeOptions(key: 20, label: "XL"),
    AppFontSizeOptions(key: 24, label: "XLL"),
  ];

  static int getFontSize(String label) {
    return allOptions.firstWhere(
      (element) => element.label == label,
      // 💡 找不到時的保底方案（回傳預設 16，或拋出更友善的訊息）
      orElse: () => AppFontSizeOptions(key: 16, label: "L"), 
    ).key;
  }

  static String getFontSizeLabel(int key) {
    return allOptions.firstWhere(
      (element) => element.key == key,
      // 💡 找不到時的保底方案（回傳預設 16，或拋出更友善的訊息）
      orElse: () => AppFontSizeOptions(key: 16, label: "L"), 
    ).label;
  }
}



// .....

// .....

// .....

// .....






