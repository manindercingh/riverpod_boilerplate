import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart' show StateProvider;
import 'package:boilerplate_riverpod/core/storage/local_storage.dart';

class AppLocaleNotifier extends Notifier<Locale> {
  static const String fallbackLanguageCode = 'en';

  @override
  Locale build() {
    return Locale(
      _validatedLanguageCode(SecureStorageHelper.instance.languageCode),
    );
  }

  Future<void> setLocale(String languageCode) async {
    final supportedLanguageCode = _supportedLanguageCodeOrNull(languageCode);
    if (supportedLanguageCode == null) return;

    await SecureStorageHelper.instance.saveLanguageCode(supportedLanguageCode);
    state = Locale(supportedLanguageCode);
  }

  String _validatedLanguageCode(String? languageCode) {
    return _supportedLanguageCodeOrNull(languageCode) ?? fallbackLanguageCode;
  }

  String? _supportedLanguageCodeOrNull(String? languageCode) {
    switch (languageCode) {
      case 'en':
      case 'ar':
        return languageCode;
      default:
        return null;
    }
  }
}

final appLocaleProvider = NotifierProvider<AppLocaleNotifier, Locale>(
  AppLocaleNotifier.new,
);

final selectedLanguageProvider = StateProvider.autoDispose<String>((ref) {
  return ref.watch(appLocaleProvider).languageCode;
});
