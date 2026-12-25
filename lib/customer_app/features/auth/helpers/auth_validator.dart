import '../../../core/utils/validators.dart';


class AuthValidator {
  AuthValidator._();

  static String? signUp({
    required String email,
    required String password,
    required String fullName,
    required String phone,
  }) {
    if (email.isEmpty || password.isEmpty || fullName.isEmpty || phone.isEmpty) {
      return 'Please fill all the details';
    }
    if (!AppValidators.isValidEmail(email)) {
      return 'Please enter a valid email.';
    }
    if (!AppValidators.isValidPhone(phone)) {
      return 'Please enter a valid phone number.';
    }
    if (password.length < AppValidators.minPasswordLength) {
      return 'Password must be at least '
          '${AppValidators.minPasswordLength} characters.';
    }
    return null;
  }

  static String? signIn(String email, String password) {
    if (email.isEmpty || password.isEmpty) {
      return "Email & password can't be empty";
    }
    if (!AppValidators.isValidEmail(email)) {
      return 'Please enter a valid email.';
    }
    return null;
  }

  static String? email(String email) {
    if (email.isEmpty) return "Email can't be empty";
    if (!AppValidators.isValidEmail(email)) {
      return 'Please enter a valid email.';
    }
    return null;
  }
}
