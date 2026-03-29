import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/features/movie/domain/usecase/movie_use_case.dart';
import 'package:flutter_clean_architecture/features/movie/presentation/bloc/movie_event.dart';
import 'package:flutter_clean_architecture/features/movie/presentation/bloc/movie_state.dart';

class MovieBloc extends Bloc<MovieEvents, MovieState> {
  final MovieUseCase movieUseCase;

  MovieBloc({required this.movieUseCase}) : super(MovieInitial()) {
    on<GetNowPlaying>(_getNowPlaying);
    on<GetTrending>(_getTrendingMovies);
    on<GetMovieDetail>(_getMovieDetails);
  }

  Future<void> _getNowPlaying(GetNowPlaying event, Emitter<MovieState> emit) async {
    emit(MovieLoading());
    final result = await movieUseCase.getNowPlaying(event.page, language: event.language);
  }

  Future<void> _getTrendingMovies(GetTrending event, Emitter<MovieState> emit) async {
    emit(MovieLoading());
    final result = await movieUseCase.getTrending(event.page, language: event.language);
    result.fold(
      (onLeft) {
        emit(MovieError(message: onLeft.toString()));
      },
      (onRight) {
        emit(MovieLoaded(movies: onRight.results));
      },
    );
  }

  Future<void> _getMovieDetails(GetMovieDetail event, Emitter<MovieState> emit) async {
    emit(MovieLoading());
    final result = await movieUseCase.getMovieDetail(event.id);
    result.fold(
      (onLeft) {
        emit(MovieError(message: onLeft.toString()));
      },
      (onRight) {
        emit(MovieDetails(movieDetails: onRight));
      },
    );
  }
}
