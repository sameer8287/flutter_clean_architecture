import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/core/routes/route_names.dart';
import 'package:flutter_clean_architecture/features/bookmark/bookmark.dart';
import 'package:flutter_clean_architecture/features/login/presentation/bloc/auth_bloc.dart';
import 'package:flutter_clean_architecture/features/login/presentation/login_screen.dart';
import 'package:flutter_clean_architecture/features/movie/data/data_source/movie_remote_data_source.dart';
import 'package:flutter_clean_architecture/features/movie/data/repository/movie_repository_impl.dart';
import 'package:flutter_clean_architecture/features/movie/domain/usecase/movie_use_case.dart';
import 'package:flutter_clean_architecture/features/movie/presentation/movie.dart';
import 'package:flutter_clean_architecture/features/profile/profile.dart';
import 'package:flutter_clean_architecture/features/todo/presentaion/todo_screen.dart';
import 'package:go_router/go_router.dart';
import '../../features/landing_page.dart';
import '../../features/movie/presentation/bloc/movie_bloc.dart';
import '../../features/todo/presentaion/bloc/todo_bloc.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _homeNavigatorKey = GlobalKey<NavigatorState>();

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: RouteName.movies,
    navigatorKey: _rootNavigatorKey,
    debugLogDiagnostics: true,
    routes: [
      homeShellRoute,

      GoRoute(
        path: RouteName.todoList,
        name: RouteName.todoList,
        pageBuilder: (context, state) {
          return MaterialPage(
            // child: BlocProvider(create: (context) => TodoCubit(), child: TodoScreen()),
            child: BlocProvider(create: (context) => TodoBloc(), child: TodoScreen()),
          );
        },
      ),

      GoRoute(
        path: RouteName.authLogin,
        name: RouteName.authLogin,
        pageBuilder: (context, state) {
          return MaterialPage(
            child: BlocProvider(create: (context) => AuthBloc(), child: LoginScreen()),
          );
        },
      ),

      // GoRoute(
      //   path: RouteName.movieDetail,
      //   name: RouteName.movieDetail,
      //
      //   pageBuilder: (context, state) {
      //     final id = int.tryParse(state.uri.queryParameters["id"] ?? "") ?? 0;
      //     return MaterialPage(child: MovieDetail(id: id));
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
            child: BlocProvider(
              create: (context) {
                final movieUseCase = MovieUseCase(
                  movieRepository: MovieRepositoryImpl(movieDataSource: MovieRemoteDataSourceImpl()),
                );
                return MovieBloc(movieUseCase: movieUseCase);
              },
              child: const Movie(),
            ),

            // ChangeNotifierProvider(
            //   create: (context) {
            //     final movieClient = MovieClient(getIt<Dio>());
            //     final movieUseCase = MovieUseCase(movieRepository: MovieRepositoryImpl(movieClient: movieClient));
            //     return MovieViewModel(movieUseCase: movieUseCase);
            //   },
            //   child: Movie(),
            // ),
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
