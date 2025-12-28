import 'package:flutter_clean_architecture/features/movie/domain/repository/movie_repository.dart';
import 'package:fpdart/fpdart.dart';
import '../../data/model/movie_detail_model.dart';
import '../../data/model/movie_list_model.dart';

typedef EitherMovieData<T> = Future<Either<String, T>>;

class MovieUseCase {
  final MovieRepository movieRepository;

  MovieUseCase({required this.movieRepository});

  EitherMovieData<MovieListModel> getNowPlaying(int page, {String? language}) async {
    return await movieRepository.getNowPlaying(page, language: language);
  }

  EitherMovieData<MovieListModel> getTrending(int page, {String? language}) async {
    return await movieRepository.getTrending(page, language: language);
  }

  EitherMovieData<MovieDetailModel> getMovieDetail(int id, {String? language}) async {
    return await movieRepository.getMovieDetail(id, language: language);
  }
}
