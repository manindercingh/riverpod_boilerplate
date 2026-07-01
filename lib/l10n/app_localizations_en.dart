// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get loginTitle => 'Welcome Back!';

  @override
  String get loginSubtitle =>
      'Log in to securely access your account and continue your workflow.';

  @override
  String get emailHint => 'Email address';

  @override
  String get passwordHint => 'Password';

  @override
  String get loginButton => 'Login';

  @override
  String get doubleClickExit => 'Double click to exit app';

  @override
  String get emailRequired => 'Please enter your email';

  @override
  String get invalidEmail => 'Please enter a valid email';

  @override
  String get passwordRequired => 'Please enter your password';

  @override
  String get passwordInvalid =>
      'Password must be at least 8 characters long and include at least one uppercase letter, one lowercase letter, one digit, and one special character.';

  @override
  String get checkInternetConnection =>
      'Please check your internet connection.';

  @override
  String get loginSuccess => 'Login successful';

  @override
  String get routeErrorTitle => 'Error';

  @override
  String get routeErrorMessage => 'No route found';

  @override
  String get camera => 'Camera';

  @override
  String get gallery => 'Gallery';

  @override
  String get cancel => 'Cancel';

  @override
  String get done => 'Done';

  @override
  String get retry => 'Retry';

  @override
  String get noOptionsFound => 'No options found';

  @override
  String get pleaseSelectAnOption => 'Please select an option';

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get globalApiRetryMessage => 'Please try again.';
}
