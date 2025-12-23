import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_clean_architecture/core/routes/route_names.dart';
import 'package:flutter_clean_architecture/features/bookmark/bookmark.dart';
import 'package:flutter_clean_architecture/features/movie/data/repository/movie_repository_impl.dart';
import 'package:flutter_clean_architecture/features/movie/domain/usecase/movie_use_case.dart';
import 'package:flutter_clean_architecture/features/movie/presentation/movie.dart';
import 'package:flutter_clean_architecture/features/movie/presentation/view_model/movie_view_model.dart';
import 'package:flutter_clean_architecture/features/profile/profile.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../features/landing_page.dart';
import '../../features/movie/data/api/movie_client.dart';
import '../di/injector.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _homeNavigatorKey = GlobalKey<NavigatorState>();

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: RouteName.movies,
    navigatorKey: _rootNavigatorKey,
    debugLogDiagnostics: true,
    routes: [
      homeShellRoute,

      // GoRoute(
      //   path: RouteName.login,
      //   name: RouteName.login,
      //   pageBuilder: (context, state) {
      //     return MaterialPage(
      //       child: ChangeNotifierProvider(
      //         create: (context) {
      //           final loginUseCase = LoginUseCase(LoginRepositoryImpl(LoginApi()));
      //           return LoginProvider(loginUseCase);
      //         },
      //         child: LoginScreen(),
      //       ),
      //     );
      //   },
      // ),
    ],
  );

  static ShellRoute get homeShellRoute => ShellRoute(
    navigatorKey: _homeNavigatorKey,
    builder: (context, state, child) {
      return LandingPage(child: child, location: state.matchedLocation);
    },
    routes: [
      GoRoute(
        path: RouteName.movies,
        name: RouteName.movies,
        pageBuilder: (context, state) {
          return MaterialPage(
            child: ChangeNotifierProvider(
              create: (context) {
                final movieClient = MovieClient(getIt<Dio>());
                final movieUseCase = MovieUseCase(movieRepository: MovieRepositoryImpl(movieClient: movieClient));
                return MovieViewModel(movieUseCase: movieUseCase);
              },
              child: Movie(),
            ),
          );
        },
      ),
      GoRoute(
        path: RouteName.saved,
        name: RouteName.saved,
        builder: (context, state) {
          return const Bookmark();
        },
      ),
      GoRoute(
        path: RouteName.profile,
        name: RouteName.profile,
        builder: (context, state) {
          return const Profile();
        },
      ),
    ],
  );
}
