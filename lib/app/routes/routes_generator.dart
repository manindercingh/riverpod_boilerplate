import 'package:flutter/material.dart';
import 'package:boilerplate_riverpod/features/auth/presentation/views/login_view/login_view.dart';
import 'package:boilerplate_riverpod/l10n/app_localizations.dart';

import '../../../features/auth/presentation/views/splash_view.dart';
import 'routes.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    Route<dynamic> page(Widget child) =>
        MaterialPageRoute(builder: (_) => child, settings: settings);

    switch (settings.name) {
      case Routes.splash:
        return page(const SplashView());
      case Routes.login:
        return page(const LoginView());
      default:
        return page(const ErrorRoute());
    }
  }
}

class ErrorRoute extends StatelessWidget {
  const ErrorRoute({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n?.routeErrorTitle ?? 'Error')),
      body: Center(child: Text(l10n?.routeErrorMessage ?? 'No route found')),
    );
  }
}
