import 'package:flutter/material.dart';
import 'package:flutter_clean_architecture/core/routes/route_names.dart';
import 'package:go_router/go_router.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _homeNavigatorKey = GlobalKey<NavigatorState>();

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: RouteName.splash,
    navigatorKey: _homeNavigatorKey,
    debugLogDiagnostics: true,
    routes: [homeShellRoute],
  );

  static ShellRoute get homeShellRoute => ShellRoute(
    navigatorKey: _homeNavigatorKey,
    builder: (context, state, child) {
      return Scaffold(body: child);
    },
    routes: [
      GoRoute(
        path: RouteName.home,
        builder: (context, state) {
          return const Scaffold(body: Center(child: Text("Home Screen")));
        },
      ),
      GoRoute(
        path: RouteName.profile,
        builder: (context, state) {
          return const Scaffold(body: Center(child: Text("Profile Screen")));
        },
      ),
    ],
  );
}
