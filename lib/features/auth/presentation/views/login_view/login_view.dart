import 'package:boilerplate_riverpod/features/auth/presentation/providers/login_provider.dart';
import 'package:boilerplate_riverpod/features/auth/presentation/states/auth_states.dart';
import 'package:boilerplate_riverpod/l10n/app_localizations.dart';
import 'package:boilerplate_riverpod/shared/helpers/helper.dart';
import 'package:boilerplate_riverpod/shared/widgets/toast_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginView extends ConsumerStatefulWidget {
  const LoginView({super.key});

  @override
  ConsumerState<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends ConsumerState<LoginView> {
  DateTime? _lastPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    ref.watch(loginProvider);
    final notifier = ref.read(loginProvider.notifier);
    ref.listen(loginProvider, (previous, next) {
      if (next is AuthSuccess && (next.action == AuthAction.login)) {
        ToastService.show(msg: l10n.loginSuccess);
      } else if (next is AuthFailed && (next.action == AuthAction.login)) {
        ToastService.show(msg: next.error);
      }
    });

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        final now = DateTime.now();

        if (_lastPressed == null ||
            now.difference(_lastPressed!) > Duration(seconds: 2)) {
          _lastPressed = now;
          ToastService.show(msg: l10n.doubleClickExit);
        } else {
          exit();
        }
      },
      child: Scaffold(),
    );
  }
}
