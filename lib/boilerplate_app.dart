import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:boilerplate_riverpod/app/config/app_locale_provider.dart';
import 'package:boilerplate_riverpod/app/theme/theme.dart';
import 'package:boilerplate_riverpod/l10n/app_localizations.dart';
import 'package:boilerplate_riverpod/shared/loaders/loader.dart';

import 'app/config/size_config.dart';
import 'app/navigation/app_navigation_observer.dart';
import 'app/routes/routes.dart';
import 'app/routes/routes_generator.dart';
import 'shared/helpers/helper.dart';
import 'shared/widgets/no_splash_scroll_behaviour.dart';

class BoilerplateApp extends ConsumerWidget {
  const BoilerplateApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(appLocaleProvider);

    return ScreenUtilInit(
      designSize: const Size(360, 690),
      child: GestureDetector(
        onTap: () {
          FocusManager.instance.primaryFocus?.unfocus();
        },
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            return OrientationBuilder(
              builder: (context, orientation) {
                SizeConfig().init(constraints, orientation);
                return MaterialApp(
                  title: AppString.appName,
                  locale: locale,
                  navigatorObservers: [AppNavigationObserver()],
                  supportedLocales: const [Locale('en'), Locale('ar')],
                  localizationsDelegates: const [
                    AppLocalizations.delegate,
                    GlobalMaterialLocalizations.delegate,
                    GlobalWidgetsLocalizations.delegate,
                    GlobalCupertinoLocalizations.delegate,
                  ],
                  navigatorKey: LoaderManager.navigatorKey,
                  scrollBehavior: NoSplashScrollBehavior(),
                  debugShowCheckedModeBanner: false,
                  theme: AppTheme().getTheme(),
                  onGenerateRoute: RouteGenerator.generateRoute,
                  onGenerateInitialRoutes: (String initialRouteName) {
                    return [
                      RouteGenerator.generateRoute(
                        const RouteSettings(name: Routes.splash),
                      ),
                    ];
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
