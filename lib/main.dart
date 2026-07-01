import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/config/provider_logs.dart';
import 'app/dependency_injection/app_injector.dart';
import 'boilerplate_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await AppInjector.initBeforeRunApp();

  runApp(
    ProviderScope(observers: [MyObserver()], child: const BoilerplateApp()),
  );
}
