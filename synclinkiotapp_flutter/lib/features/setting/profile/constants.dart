class ProfileEditKey {
  static const name = "profile-name";
  static const account = "profile-account";
  static const address = "profile-address";
  static const phone = "profile-phone";
  static const allKeys = [
    name,
    account,
    address,
    phone,
  ];
  static String fullKey(String tempKey, String field) => "${tempKey}_$field";
}