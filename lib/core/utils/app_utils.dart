import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:boilerplate_riverpod/core/base/all_enums.dart';
import 'package:boilerplate_riverpod/shared/helpers/helper.dart';
import 'package:boilerplate_riverpod/shared/widgets/toast_service.dart';
import 'package:mime/mime.dart';

class Utils {
  Utils._();

  static Future<bool> hasNetwork({bool? showToast}) async {
    var connectivityResult = await Connectivity().checkConnectivity();
    if (connectivityResult.isEmpty ||
        connectivityResult.first == ConnectivityResult.none) {
      ToastService.show(
        msg: "Please check your Internet Connection",
        isError: true,
      );
      return false;
    } else {
      return true;
    }
  }

  static String? getFileType(String path) {
    final mimeType = lookupMimeType(path);
    String? result = mimeType?.substring(0, mimeType.indexOf('/'));
    return result;
  }

  static void hideKeyboard() {
    FocusManager.instance.primaryFocus?.unfocus();
  }

  static void initCall({required VoidCallback onInitCall}) {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      Future.delayed(Duration.zero, onInitCall);
    });
  }

  static void changeStatusBarColor({required Color statusBarColor}) {
    initCall(
      onInitCall: () {
        SystemChrome.setSystemUIOverlayStyle(
          SystemUiOverlayStyle(
            statusBarColor: statusBarColor,
            systemNavigationBarColor: AppColors.transparent,
            statusBarIconBrightness:
                Brightness.dark, // or Brightness.light depending on contrast
          ),
        );
      },
    );
  }

  static String? _cachedTimezone;

  static String? get timezone => _cachedTimezone;

  static String getCardIconUrl(String? input) {
    if (input == null || input.isEmpty) {
      return "";
    }

    final card = input.replaceAll(RegExp(r'\s+'), '');

    // VISA
    if (card.startsWith('4')) {
      return "https://cdn.simpleicons.org/visa/1A1F71";
    }

    // MASTERCARD (51–55)
    if (RegExp(r'^5[1-5]').hasMatch(card)) {
      return "https://cdn.simpleicons.org/mastercard/EB001B";
    }

    // AMEX
    if (RegExp(r'^(34|37)').hasMatch(card)) {
      return "https://cdn.simpleicons.org/americanexpress/2E77BC";
    }

    // DISCOVER
    if (RegExp(r'^(6011|65)').hasMatch(card)) {
      return "https://cdn.simpleicons.org/discover/FF6000";
    }

    return "";
  }

  CardType getCardType(String? input) {
    if (input == null || input.isEmpty) return CardType.unknown;

    final card = input.replaceAll(RegExp(r'\s+'), '');

    if (card.startsWith('4')) {
      return CardType.visa;
    }

    if (RegExp(r'^(5[1-5])').hasMatch(card)) {
      return CardType.mastercard;
    }

    if (RegExp(r'^(34|37)').hasMatch(card)) {
      return CardType.amex;
    }

    if (RegExp(r'^(6011|65)').hasMatch(card)) {
      return CardType.discover;
    }

    return CardType.unknown;
  }
}

class NameParser {
  static ({String firstName, String lastName}) split(String? displayName) {
    if (displayName == null || displayName.trim().isEmpty) {
      return (firstName: '', lastName: '');
    }

    // Normalize spaces
    final parts = displayName
        .trim()
        .split(RegExp(r'\s+'))
        .where((e) => e.isNotEmpty)
        .toList();

    if (parts.isEmpty) {
      return (firstName: '', lastName: '');
    }

    if (parts.length == 1) {
      return (firstName: parts.first, lastName: '');
    }

    // First word = first name, rest = last name
    return (firstName: parts.first, lastName: parts.sublist(1).join(' '));
  }
}
