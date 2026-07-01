import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:boilerplate_riverpod/shared/helpers/helper.dart';
import 'package:boilerplate_riverpod/shared/widgets/common_app_button.dart';

import '../../shared/loaders/loader.dart';

class NumbersRestrictFormatter extends TextInputFormatter {
  final String defaultText;
  final String? fieldLabel;
  final List<String> restrictedKeywords;

  NumbersRestrictFormatter({
    this.defaultText = "",
    this.fieldLabel,
    List<String>? additionalRestrictedWords,
  }) : restrictedKeywords = [...(additionalRestrictedWords ?? [])];

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final input = newValue.text.toLowerCase();

    // Only validate if input has 3 or more characters
    if (input.trim().length >= 3) {
      final hasRestrictedWord = restrictedKeywords.any((word) {
        return input
            .replaceAll(' ', '')
            .contains(word.toLowerCase().replaceAll(' ', ''));
      });

      final hasNumberPattern = _containsPhoneNumber(input);

      if (hasRestrictedWord || hasNumberPattern) {
        openErrorDialog(
          message: hasRestrictedWord
              ? "Entered ${fieldLabel ?? "text"} is restricted"
              : "Sharing phone numbers is not allowed",
        );

        return TextEditingValue(
          text: defaultText,
          selection: TextSelection.collapsed(offset: defaultText.length),
        );
      }
    }

    return newValue;
  }

  bool _containsPhoneNumber(String input) {
    final sanitized = input.replaceAll(RegExp(r'[\s\-\(\)\+]'), '');
    final phoneRegex = RegExp(r'\d{3,15}');
    return phoneRegex.hasMatch(sanitized);
  }

  void openErrorDialog({required String message}) {
    showDialog(
      context: LoaderManager.navigatorKey.currentContext!,
      builder: (context) {
        return Dialog(
          backgroundColor: AppColors.transparent,
          child: PopScope(
            canPop: false,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 25),
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    "Attention ⚠️",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      message,
                      textAlign: TextAlign.center,
                      style: context.appTextTheme.bodyLarge,
                    ),
                  ),
                  20.pixelH,
                  CommonButton(
                    width: context.width * .32,
                    height: 44,
                    onTap: backWithoutContext,
                    text: 'Okay',
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
