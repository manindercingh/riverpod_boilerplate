class Validator {
  Validator._();

  static bool emailValidation(String email) {
    return RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    ).hasMatch(email);
  }

  static bool passcodeValidation(String passcode) {
    return RegExp(
      r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[!@#$&*~]).{8,}$',
    ).hasMatch(passcode);
  }

  static String? validateLogin({
    required String email,
    required String password,
    required String emailRequiredMessage,
    required String invalidEmailMessage,
    required String passwordRequiredMessage,
    required String invalidPasswordMessage,
  }) {
    if (email.isEmpty) return emailRequiredMessage;
    if (!emailValidation(email)) return invalidEmailMessage;
    if (password.isEmpty) return passwordRequiredMessage;
    if (!passcodeValidation(password)) return invalidPasswordMessage;

    return null;
  }

  static String? validateConfirmedPassword({
    required String password,
    required String confirmPassword,
    required String passwordRequiredMessage,
    required String invalidPasswordMessage,
    required String confirmPasswordRequiredMessage,
    required String confirmPasswordMismatchMessage,
  }) {
    if (password.isEmpty) return passwordRequiredMessage;
    if (!passcodeValidation(password)) return invalidPasswordMessage;
    if (confirmPassword.isEmpty) return confirmPasswordRequiredMessage;
    if (password != confirmPassword) return confirmPasswordMismatchMessage;

    return null;
  }
}
