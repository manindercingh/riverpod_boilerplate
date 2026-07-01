import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:boilerplate_riverpod/app/theme/theme.dart';
import 'package:boilerplate_riverpod/core/storage/local_storage.dart';
import 'package:boilerplate_riverpod/shared/loaders/loader.dart';

export 'package:boilerplate_riverpod/app/constants/app_strings.dart';
export 'package:boilerplate_riverpod/app/theme/app_colors.dart';

part 'extensions.dart';

void exit() {
  SystemNavigator.pop();
}

double safeAreaHeight(BuildContext context) {
  return (MediaQuery.of(context).padding.top) /*+
          MediaQuery.of(context).padding.bottom)*/ +
      15;
}

void unFocus(BuildContext context) {
  FocusScope.of(context).unfocus();
}

SizedBox yHeight(double height) {
  return SizedBox(height: height);
}

SizedBox xWidth(double width) {
  return SizedBox(width: width);
}

Future<dynamic> pushTo(BuildContext context, Widget widget) async {
  return await Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => widget),
  );
}

void pushReplacement(BuildContext context, Widget widget) {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (context) => widget),
  );
}

void pushRemoveUtil(BuildContext context, Widget widget) {
  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(builder: (context) => widget),
    (route) {
      return false;
    },
  );
}

void offAllNamed(BuildContext context, String routesName, {Object? arguments}) {
  Navigator.pushNamedAndRemoveUntil(
    context,
    routesName,
    arguments: arguments,
    (Route<dynamic> route) => false,
  );
}

Future<dynamic> toNamed(
  BuildContext context,
  String routesName, {
  Object? args,
}) async {
  return Navigator.pushNamed(context, routesName, arguments: args);
}

void back(BuildContext context, {dynamic result, int times = 1}) {
  if (times > 1) {
    int count = 0;
    Navigator.of(context).popUntil((_) => count++ >= times);
  } else {
    Navigator.pop(context, result);
  }
}

void back2LastNamed(BuildContext context, String routeName) {
  Navigator.of(context).pushNamedAndRemoveUntil(routeName, (route) => false);
}

void backWithoutContext({dynamic result, int times = 1}) {
  var context = LoaderManager.navigatorKey.currentState?.context;

  if (times > 1) {
    int count = 0;
    Navigator.of(context!).popUntil((_) => count++ >= times);
  } else {
    Navigator.pop(context!, result);
  }
}

logConsole(dynamic object, {dynamic tag, bool ignorePrint = false}) {
  if (ignorePrint) {
    return;
  }

  tag = "${tag ?? ""}";

  if (object.toString().isNotEmpty) {
    log(
      object.toString(),
      name: tag.isNotEmpty
          ? tag.toString().replaceAll("Instance of ", "").replaceAll("'", "")
          : "FlutterBoilerplate",
    );
  }
}

void printLog(dynamic msg, {String fun = ""}) {
  _printLog(' $fun=> ${msg.toString()}');
}

void functionLog({required dynamic msg, required dynamic fun}) {
  _printLog("${fun.toString()} ::==> ${msg.toString()}");
}

void _printLog(dynamic msg, {String name = "Riverpod"}) {
  if (kDebugMode) {
    logConsole(msg, tag: name);
  }
}

void blocLog({required String msg, required String bloc}) {
  _printLog("${bloc.toString()} ::==> ${msg.toString()}");
}

bool emailValidation(String email) {
  Pattern pattern =
      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
  RegExp regex = RegExp(pattern.toString());
  return regex.hasMatch(email);
}

Widget customLoader({
  double height = 55,
  double width = 100,
  Color color = Colors.black,
  double? value,
}) {
  return SizedBox(
    /*  child: Lottie.asset(Assets.buttonLoader,
      height: height,
      width: width,),*/
  );
}

checkPostLocked(int price) {
  return (price == 1);
}

bool isHtml(String input) {
  final RegExp htmlRegex = RegExp(r"<[^>]*>");
  return htmlRegex.hasMatch(input);
}
