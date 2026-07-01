import 'package:flutter/material.dart';
import 'package:boilerplate_riverpod/shared/helpers/helper.dart';

class AppNavigationObserver extends NavigatorObserver {
  static String? currentRoute;

  void _updateRoute(Route<dynamic>? route) {
    currentRoute = route?.settings.name;
    final args = route?.settings.arguments;
    logConsole('Screen:$currentRoute ${args ?? ""}', tag: this);
  }

  @override
  void didPush(Route route, Route? previousRoute) {
    _updateRoute(route);
    super.didPush(route, previousRoute);
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    _updateRoute(previousRoute);
    super.didPop(route, previousRoute);
  }

  @override
  void didReplace({Route? newRoute, Route? oldRoute}) {
    _updateRoute(newRoute);
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
  }
}
