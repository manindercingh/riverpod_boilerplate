// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get loginTitle => 'مرحبًا بعودتك';

  @override
  String get loginSubtitle =>
      'سجّل الدخول للوصول إلى حسابك بأمان ومتابعة عملك.';

  @override
  String get emailHint => 'عنوان البريد الإلكتروني';

  @override
  String get passwordHint => 'كلمة المرور';

  @override
  String get loginButton => 'تسجيل الدخول';

  @override
  String get doubleClickExit => 'اضغط مرتين للخروج من التطبيق';

  @override
  String get emailRequired => 'يرجى إدخال بريدك الإلكتروني';

  @override
  String get invalidEmail => 'يرجى إدخال بريد إلكتروني صالح';

  @override
  String get passwordRequired => 'يرجى إدخال كلمة المرور';

  @override
  String get passwordInvalid =>
      'يجب أن تتكون كلمة المرور من 8 أحرف على الأقل وتحتوي على حرف كبير وحرف صغير ورقم ورمز خاص واحد على الأقل.';

  @override
  String get checkInternetConnection => 'يرجى التحقق من اتصالك بالإنترنت.';

  @override
  String get loginSuccess => 'تم تسجيل الدخول بنجاح';

  @override
  String get routeErrorTitle => 'خطأ';

  @override
  String get routeErrorMessage => 'لم يتم العثور على المسار';

  @override
  String get camera => 'الكاميرا';

  @override
  String get gallery => 'المعرض';

  @override
  String get cancel => 'إلغاء';

  @override
  String get done => 'تم';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get noOptionsFound => 'لم يتم العثور على خيارات';

  @override
  String get pleaseSelectAnOption => 'يرجى تحديد خيار';

  @override
  String get somethingWentWrong => 'حدث خطأ ما';

  @override
  String get globalApiRetryMessage => 'يرجى المحاولة مرة أخرى.';
}
