import 'package:fpdart/fpdart.dart';
import '../../data/model/movie_detail_model.dart';
import '../../data/model/movie_list_model.dart';

typedef EitherMovieList<T> = Future<Either<String, T>>;

abstract class MovieRepository {

  EitherMovieList<MovieListModel> getNowPlaying(int page, {String? language});

  EitherMovieList<MovieListModel> getTrending(int page, {String? language});

  EitherMovieList<MovieDetailModel> getMovieDetail(int id, {String? language});
}
