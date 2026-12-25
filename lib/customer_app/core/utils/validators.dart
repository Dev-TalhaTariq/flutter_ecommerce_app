class AppValidators {
  AppValidators._();

  static const int minPasswordLength = 6;

  static final _emailPattern = RegExp(r'^[\w.+\-]+@([\w\-]+\.)+[\w\-]{2,}$');
  static final _phonePattern = RegExp(r'^\+?[0-9]{10,15}$');
  static final _separators = RegExp(r'[\s-]');

  static bool isValidEmail(String value) => _emailPattern.hasMatch(value);

  static bool isValidPhone(String value) =>
      _phonePattern.hasMatch(value.replaceAll(_separators, ''));

  static String? email(String? value) {
    final v = (value ?? '').trim();
    if (v.isEmpty) return "Email is required";
    if (!isValidEmail(v)) return "Enter a valid email";
    return null;
  }

  static String? password(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return "Password is required";
    if (v.length < minPasswordLength) {
      return "At least $minPasswordLength characters";
    }
    return null;
  }

  static String? loginPassword(String? value) {
    if ((value ?? '').isEmpty) return "Password is required";
    return null;
  }

  static String? phone(String? value) {
    final v = (value ?? '').trim();
    if (v.isEmpty) return "Phone is required";
    if (!isValidPhone(v)) return "Enter a valid phone number";
    return null;
  }

  static String? notEmpty(String? value, String field) {
    if ((value ?? '').trim().isEmpty) return "$field is required";
    return null;
  }
}
