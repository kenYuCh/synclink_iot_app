class ResetPasswordEditKey {
  static const oldPassword = "reset-password-old-password";
  static const newPassword = "reset-password-new-password";
  static const confirmPassword = "reset-password-confirm-password";
  static const allKeys = [
    oldPassword,
    newPassword,
    confirmPassword,
  ];
  static String fullKey(String tempKey, String field) => "${tempKey}_$field";
}