import '../../data/model/movie_detail_model.dart';
import '../../data/model/movie_list_model.dart';
import '../usecase/movie_use_case.dart';


abstract class MovieRepository {

  EitherMovieData<MovieListModel> getNowPlaying(int page, {String? language});

  EitherMovieData<MovieListModel> getTrending(int page, {String? language});

  EitherMovieData<MovieDetailModel> getMovieDetail(int id, {String? language});
}
