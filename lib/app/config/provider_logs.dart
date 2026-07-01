import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:boilerplate_riverpod/shared/helpers/helper.dart';

final class MyObserver extends ProviderObserver {
  @override
  void didAddProvider(ProviderObserverContext context, Object? value) {
    printLog('${context.provider} was initialized with $value');
  }

  @override
  void didDisposeProvider(ProviderObserverContext context) {
    printLog('${context.provider} disposed');
  }

  @override
  void didUpdateProvider(
    ProviderObserverContext context,
    Object? previousValue,
    Object? newValue,
  ) {
    printLog('${context.provider} updated from $previousValue to $newValue');
  }

  @override
  void providerDidFail(
    ProviderObserverContext context,
    Object error,
    StackTrace stackTrace,
  ) {
    printLog('${context.provider} threw $error at $stackTrace');
  }
}
