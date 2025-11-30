import 'package:flutter/material.dart';
import 'package:flutter_clean_architecture/core/config/app_config.dart';
import 'package:flutter_clean_architecture/core/routes/app_router.dart';

void main() {
  AppConfig().init(ENV.DEV); // or ENV.PROD based on your environment
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: AppConfig().environment.appName,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routerConfig: AppRouter.router,
      debugShowCheckedModeBanner: false,
      // routes: AppRouter.router,
    );
  }
}
