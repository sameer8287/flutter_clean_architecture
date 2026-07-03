import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/core/config/app_config.dart';
import 'package:flutter_clean_architecture/core/di/injector.dart';
import 'package:flutter_clean_architecture/core/localization/generated/l10n.dart';
import 'package:flutter_clean_architecture/core/routes/app_router.dart';
import 'package:flutter_clean_architecture/core/utiles/app_logger.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:leak_tracker/leak_tracker.dart';
import 'core/app_bloc_observer.dart';

void main() {
  FlutterError.onError = (FlutterErrorDetails details) {
    // Forward to zone as well
    Zone.current.handleUncaughtError(details.exception, details.stack ?? StackTrace.empty);
  };

  runZonedGuarded(
    () {
      WidgetsFlutterBinding.ensureInitialized();

      // LeakTracking.phase = PhaseSettings(leakDiagnosticConfig: LeakDiagnosticConfig(collectStackTraceOnStart: true));
      // FlutterMemoryAllocations.instance.addListener(
      //       (ObjectEvent event) => LeakTracking.dispatchObjectEvent(event.toMap()),
      // );
      // LeakTracking.start();
      AppConfig().init(ENV.DEV); // or ENV.PROD based on your environment
      setupDI();
      Bloc.observer = AppBlocObserver();

      runApp(const MyApp());
    },
    (error, stack) {
      AppLogger.e(" runZonedGuarded Error ${error.toString()}");
      // AppLogger.e(stack.toString());
    },
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: AppConfig().environment.appName,
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
      routerConfig: AppRouter.router,
      debugShowCheckedModeBanner: false,
      supportedLocales: S.delegate.supportedLocales,
      localizationsDelegates: [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      // routes: AppRouter.router,
    );
  }
}
